//! Build TDLib for a cross target from a single host.
//!
//! This build drives TDLib's existing CMake build with Zig as the
//! cross compiler (see cmake/zig.toolchain.cmake). The heavy lifting
//! lives in scripts/build-target.sh; this file is the `zig build`
//! entry point so the experiment behaves like a normal Zig project.
//!
//! Usage:
//!   zig build -Dcross-target=x86_64-linux-gnu
//!   zig build -Dcross-target=aarch64-linux-gnu -Dbuild-type=Release

const std = @import("std");

pub fn build(b: *std.Build) void {
    const cross_target = b.option(
        []const u8,
        "cross-target",
        "Zig target triple to build TDLib for",
    ) orelse "x86_64-linux-gnu";
    const build_type = b.option(
        []const u8,
        "build-type",
        "CMake build type (Release, RelWithDebInfo, Debug)",
    ) orelse "Release";

    const run = b.addSystemCommand(&.{
        "sh",
        "scripts/build-target.sh",
        cross_target,
        build_type,
    });
    run.has_side_effects = true;

    const build_step = b.step("build", "Build libtdjson for the cross target");
    build_step.dependOn(&run.step);
    b.default_step = build_step;
}
