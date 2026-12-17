//! Build TDLib (`libtdjson`) for a cross target from a single host.
//!
//! Everything is driven from Zig — no shell scripts:
//! - zlib and OpenSSL come from Zig packages (see build.zig.zon,
//!   allyourcodebase/zlib + allyourcodebase/openssl) and are built
//!   by Zig for the requested triple, then handed to CMake.
//! - TDLib's CMake build runs with Zig compilers via the per-triple
//!   toolchain files in cmake/ (adapted from mrexodia/zig-cross).
//! - Host-side source generation (gperf tables, TL codegen) runs
//!   first with host tools, because cross builds cannot run them.
//!
//! Usage:
//!   zig build -Dcross-target=x86_64-windows-gnu
//!   zig build -Dcross-target=x86_64-linux-gnu

const std = @import("std");

/// Dependency install paths can be relative (`.zig-cache/i/...`).
/// CMake resolves relative library paths against the build dir,
/// so always hand it absolute paths.
fn absDepPath(b: *std.Build, path: []const u8) []const u8 {
    if (std.fs.path.isAbsolute(path)) return path;
    return b.pathJoin(&.{ b.pathFromRoot("."), path });
}

fn pathExists(b: *std.Build, path: []const u8) bool {
    std.Io.Dir.accessAbsolute(b.graph.io, path, .{}) catch return false;
    return true;
}

fn gitHead(b: *std.Build, vendor_abs: []const u8) ?[]const u8 {
    const result = std.process.run(b.allocator, b.graph.io, .{
        .argv = &.{ "git", "-C", vendor_abs, "rev-parse", "HEAD" },
        .stdout_limit = .limited(1024),
    }) catch return null;
    if (result.term != .exited or result.term.exited != 0) return null;
    return std.mem.trim(u8, result.stdout, " \t\r\n");
}

pub fn build(b: *std.Build) !void {
    const triple = b.option(
        []const u8,
        "cross-target",
        "Zig target triple, e.g. x86_64-windows-gnu",
    ) orelse "x86_64-linux-gnu";
    const build_type = b.option(
        []const u8,
        "build-type",
        "CMake build type (Release, RelWithDebInfo, Debug)",
    ) orelse "Release";
    const jobs_opt = b.option(u32, "jobs", "Parallel jobs (0 = CPU count)");
    // SDK sysroot for targets whose libc headers Zig does not bundle
    // (Android NDK, Apple SDKs), passed via the TD_SYSROOT env var.
    // Propagates to every Compile step in the graph (including
    // dependencies) and to CMake via TD_SYSROOT.
    const sysroot = b.graph.environ_map.get("TD_SYSROOT");
    if (sysroot) |s| b.sysroot = s;

    // --- TDLib source (pinned by ../native_prebuilt.yaml) ----------
    const config_text = std.Io.Dir.cwd().readFileAlloc(
        b.graph.io,
        "../native_prebuilt.yaml",
        b.allocator,
        .limited(1 << 20),
    ) catch {
        std.log.err("cannot read ../native_prebuilt.yaml for the TDLib pin", .{});
        return error.InvalidConfiguration;
    };
    const rev_marker = "\n  revision: ";
    const rev_start = (std.mem.indexOf(u8, config_text, rev_marker) orelse {
        std.log.err("no source.revision pin in ../native_prebuilt.yaml", .{});
        return error.InvalidConfiguration;
    }) + rev_marker.len;
    const rev_end = std.mem.indexOfScalarPos(u8, config_text, rev_start, '\n') orelse config_text.len;
    const td_rev = std.mem.trim(u8, config_text[rev_start..rev_end], " \t\r");

    const vendor_abs = b.pathFromRoot("vendor/td");
    const out_abs = b.pathFromRoot(b.fmt("out/{s}", .{triple}));
    const build_abs = b.pathJoin(&.{ out_abs, "build" });
    const toolchain_abs = b.pathFromRoot(b.fmt("cmake/{s}.cmake", .{triple}));

    if (!pathExists(b, toolchain_abs)) {
        std.log.err("no CMake toolchain for target {s} (missing cmake/{s}.cmake)", .{ triple, triple });
        return error.InvalidConfiguration;
    }

    const query = std.Target.Query.parse(.{
        .arch_os_abi = triple,
    }) catch {
        std.log.err("invalid -Dcross-target triple: {s}", .{triple});
        return error.InvalidConfiguration;
    };

    // Every target uses the Zig-built dependencies below. (The
    // host target used system OpenSSL/zlib first; Zig deps remove
    // CI variance from distro library layouts.)
    const use_zig_deps = true;

    // Android/iOS Zig builds remain experimental: Zig bundles no
    // Bionic/iOS headers, so dependency compiles need an SDK
    // sysroot (TD_SYSROOT) and still fail late. CI uses the proven
    // native_prebuilt recipes for these targets.
    const early_os = query.os_tag orelse .linux;
    const early_abi = query.abi orelse .none;
    if ((early_os == .linux and (early_abi == .android or early_abi == .androideabi)) or early_os == .ios) {
        std.log.warn("Android/iOS Zig builds are experimental and unsupported in CI; use the native_prebuilt recipes instead", .{});
    }

    var deps_args = std.ArrayList([]const u8).empty;
    defer deps_args.deinit(b.allocator);

    var deps_ready: ?*std.Build.Step = null;
    if (use_zig_deps) {
        const zlib_dep = b.dependency("zlib", .{
            .target = query,
            .optimize = std.builtin.OptimizeMode.ReleaseFast,
            .pie = true,
        });
        const zlib_install = &zlib_dep.builder.install_tls.step;
        _ = zlib_dep.artifact("z");

        // TLS library by OS. LibreSSL (allyourcodebase/libressl)
        // covers Windows/macOS/Linux but its recipe panics on
        // Android/iOS ABIs. The AYC OpenSSL recipe feeds ELF
        // assembly to Windows, but its C fallback works for
        // Android and iOS arm64.
        const os_tag = query.os_tag orelse .linux;
        const is_windows = os_tag == .windows;

        var tls_prefix: []const u8 = undefined;
        var tls_include: []const u8 = undefined;
        var ssl_lib_path: []const u8 = undefined;
        var crypto_lib_path: []const u8 = undefined;
        var tls_install: *std.Build.Step = undefined;

        const abi_tag = query.abi orelse .none;
        const is_android = os_tag == .linux and (abi_tag == .android or abi_tag == .androideabi);
        if (is_android or os_tag == .ios) {
            const openssl_dep = b.dependency("openssl", .{
                .target = query,
                .optimize = std.builtin.OptimizeMode.ReleaseFast,
            });
            _ = openssl_dep.artifact("openssl");
            tls_install = &openssl_dep.builder.install_tls.step;
            tls_prefix = absDepPath(b, openssl_dep.builder.getInstallPath(.prefix, "."));
            tls_include = absDepPath(b, openssl_dep.builder.getInstallPath(.header, ""));
            ssl_lib_path = absDepPath(b, openssl_dep.builder.getInstallPath(.lib, "libopenssl.a"));
            crypto_lib_path = ssl_lib_path;
        } else {
            const libressl_dep = b.dependency("libressl", .{
                .target = query,
                .optimize = std.builtin.OptimizeMode.ReleaseFast,
                .@"enable-asm" = false,
            });
            _ = libressl_dep.artifact("ssl");
            _ = libressl_dep.artifact("crypto");
            tls_install = &libressl_dep.builder.install_tls.step;
            tls_prefix = absDepPath(b, libressl_dep.builder.getInstallPath(.prefix, "."));
            tls_include = absDepPath(b, libressl_dep.builder.getInstallPath(.header, ""));
            // Installed names differ per OS: Windows <name>.lib,
            // other targets lib<name>.a.
            const ssl_lib = if (is_windows) "ssl.lib" else "libssl.a";
            const crypto_lib = if (is_windows) "crypto.lib" else "libcrypto.a";
            ssl_lib_path = absDepPath(b, libressl_dep.builder.getInstallPath(.lib, ssl_lib));
            crypto_lib_path = absDepPath(b, libressl_dep.builder.getInstallPath(.lib, crypto_lib));
        }
        tls_install.dependOn(zlib_install);
        deps_ready = tls_install;

        const z_lib = if (is_windows) "z.lib" else "libz.a";
        const zlib_prefix = absDepPath(b, zlib_dep.builder.getInstallPath(.prefix, "."));
        deps_args.appendSlice(b.allocator, &.{
            b.fmt("-DCMAKE_PREFIX_PATH={s};{s}", .{ zlib_prefix, tls_prefix }),
            b.fmt("-DOPENSSL_ROOT_DIR={s}", .{tls_prefix}),
            b.fmt("-DOPENSSL_INCLUDE_DIR={s}", .{tls_include}),
            b.fmt("-DOPENSSL_SSL_LIBRARY={s}", .{ssl_lib_path}),
            b.fmt("-DOPENSSL_CRYPTO_LIBRARY={s}", .{crypto_lib_path}),
            b.fmt("-DZLIB_INCLUDE_DIR={s}", .{absDepPath(b, zlib_dep.builder.getInstallPath(.header, ""))}),
            b.fmt("-DZLIB_LIBRARY={s}", .{absDepPath(b, zlib_dep.builder.getInstallPath(.lib, z_lib))}),
        }) catch @panic("oom");
        if (is_windows) {
            // LibreSSL needs bcrypt (getentropy), zlib objects carry
            // UBSan instrumentation from the Zig build, and sockets
            // need ws2_32. CMake does not know these, so pass them
            // as shared-linker flags through the zig-c++ driver.
            deps_args.appendSlice(b.allocator, &.{
                "-DCMAKE_SHARED_LINKER_FLAGS=-lbcrypt -lws2_32 -fsanitize=undefined",
            }) catch @panic("oom");
        }
    }
    // --- Ensure pinned TDLib checkout in vendor/td ------------------
    var source_ready: ?*std.Build.Step = null;
    if (!pathExists(b, b.pathJoin(&.{ vendor_abs, ".git" }))) {
        const clone = b.addSystemCommand(&.{
            "git",                             "clone",    "--filter=blob:none", "--no-checkout",
            "https://github.com/tdlib/td.git", vendor_abs,
        });
        source_ready = &clone.step;
    }
    const head = gitHead(b, vendor_abs);
    if (head == null or !std.mem.eql(u8, head.?, td_rev)) {
        const fetch = b.addSystemCommand(&.{
            "git", "-C", vendor_abs, "fetch", "--depth", "1", "origin", td_rev,
        });
        if (source_ready) |s| fetch.step.dependOn(s);
        const checkout = b.addSystemCommand(&.{
            "git", "-C", vendor_abs, "checkout", "-q", td_rev,
        });
        checkout.step.dependOn(&fetch.step);
        source_ready = &checkout.step;
    }

    // --- Host generation phase --------------------------------------
    // Cross builds cannot run TDLib generators; produce the sources
    // once with host tools (prepare_cross_compiling), mirroring the
    // TD_GENERATE_SOURCE_FILES flow in native_prebuilt.yaml.
    var gen_ready: ?*std.Build.Step = source_ready;
    // Completion record keyed by revision, touched only after the
    // whole generation target succeeds. It lives inside the vendor
    // checkout, so deleting the checkout invalidates it too, and a
    // revision mismatch always regenerates. A single generated file
    // appearing early (or surviving a pin change) must not skip
    // generation and reuse partial or outdated outputs.
    const gen_stamp = b.pathJoin(&.{ vendor_abs, b.fmt(".zig-generated-{s}.stamp", .{td_rev}) });
    if (!pathExists(b, gen_stamp) or head == null or !std.mem.eql(u8, head.?, td_rev)) {
        const gen_dir = b.pathFromRoot("out/host-gen");
        const gen_configure = b.addSystemCommand(&.{
            "cmake",                                        "-S",                            vendor_abs, "-B", gen_dir,
            b.fmt("-DCMAKE_BUILD_TYPE={s}", .{build_type}), "-DTD_GENERATE_SOURCE_FILES=ON",
        });
        if (gen_ready) |s| gen_configure.step.dependOn(s);
        const gen_build = b.addSystemCommand(&.{
            "cmake",    "--build",                 gen_dir,
            "--target", "prepare_cross_compiling",
        });
        gen_build.step.dependOn(&gen_configure.step);
        const stamp = b.addSystemCommand(&.{ "touch", gen_stamp });
        stamp.step.dependOn(&gen_build.step);
        gen_ready = &stamp.step;
    }

    // --- Cross configure + build ------------------------------------
    var configure_argv = std.ArrayList([]const u8).empty;
    defer configure_argv.deinit(b.allocator);
    configure_argv.appendSlice(b.allocator, &.{
        "cmake",                                               "-S",                                           vendor_abs,                                                                   "-B", build_abs,
        b.fmt("-DCMAKE_TOOLCHAIN_FILE={s}", .{toolchain_abs}), b.fmt("-DCMAKE_BUILD_TYPE={s}", .{build_type}), b.fmt("-DCMAKE_INSTALL_PREFIX={s}", .{b.pathJoin(&.{ out_abs, "install" })}),
    }) catch @panic("oom");
    configure_argv.appendSlice(b.allocator, deps_args.items) catch @panic("oom");
    if (pathExists(b, "/usr/bin/sccache") or pathExists(b, "/usr/local/bin/sccache")) {
        configure_argv.appendSlice(b.allocator, &.{
            "-DCMAKE_C_COMPILER_LAUNCHER=sccache",
            "-DCMAKE_CXX_COMPILER_LAUNCHER=sccache",
        }) catch @panic("oom");
    }

    // CMake cannot switch toolchain files in an existing build tree.
    const cache_file = b.pathJoin(&.{ build_abs, "CMakeCache.txt" });
    if (pathExists(b, cache_file)) {
        const cache_text = std.Io.Dir.cwd().readFileAlloc(
            b.graph.io,
            cache_file,
            b.allocator,
            .limited(1 << 24),
        ) catch "";
        // Cache entries are typed (`NAME:TYPE=value`); compare the
        // parsed CMAKE_TOOLCHAIN_FILE value with the wanted path.
        const cached_toolchain: ?[]const u8 = blk: {
            const marker = "\nCMAKE_TOOLCHAIN_FILE:";
            const start = (std.mem.indexOf(u8, cache_text, marker) orelse break :blk null) + marker.len;
            const eq = std.mem.indexOfScalarPos(u8, cache_text, start, '=') orelse break :blk null;
            const end = std.mem.indexOfScalarPos(u8, cache_text, eq, '\n') orelse cache_text.len;
            break :blk std.mem.trim(u8, cache_text[eq + 1 .. end], " \t\r");
        };
        if (cached_toolchain == null or !std.mem.eql(u8, cached_toolchain.?, toolchain_abs)) {
            const wipe = b.addSystemCommand(&.{ "rm", "-rf", build_abs });
            if (gen_ready) |s| wipe.step.dependOn(s);
            gen_ready = &wipe.step;
        }
    }

    const configure = b.addSystemCommand(configure_argv.items);
    if (sysroot) |s| configure.setEnvironmentVariable("TD_SYSROOT", s);
    if (gen_ready) |s| configure.step.dependOn(s);
    if (deps_ready) |ready| configure.step.dependOn(ready);

    const cpu_jobs: u32 = std.math.cast(u32, std.Thread.getCpuCount() catch 4) orelse 4;
    const jobs: u32 = if (jobs_opt) |j| (if (j == 0) cpu_jobs else j) else cpu_jobs;
    const build_cmd = b.addSystemCommand(&.{
        "cmake",                 "--build", build_abs, "--target", "tdjson",
        b.fmt("-j{d}", .{jobs}),
    });
    build_cmd.step.dependOn(&configure.step);
    build_cmd.has_side_effects = true;

    const build_step = b.step("build", "Build libtdjson for the cross target");
    build_step.dependOn(&build_cmd.step);
    b.default_step.dependOn(build_step);
}
