# tdlib-zig

Attempt to build TDLib (`libtdjson`) for many targets from a single
host by using Zig as the cross compiler for TDLib's existing CMake
build.

Why Zig:

- One host builds every target. No per-OS runners or NDK/Xcode
  installs just to start a cross build.
- `zig cc`/`zig c++` bundle clang and each target libc, so a triple
  such as `aarch64-linux-gnu` is a compiler flag, not a sysroot hunt.
- Zig's on-disk cache plus `sccache` (when present) keep rebuilds
  across targets fast.

## Layout

- `build.zig` — `zig build` entry point. Options:
  `-Dcross-target=<triple>` and `-Dbuild-type=<type>`.
- `cmake/zig-toolchain.cmake` — shared CMake toolchain that maps
  the triple to `CMAKE_SYSTEM_NAME`/`CMAKE_SYSTEM_PROCESSOR` and
  points CMake at the Zig shims with `-target <triple>` attached to
  the compiler. Adapted from
  [mrexodia/zig-cross](https://github.com/mrexodia/zig-cross) and
  its [zig.news article](https://zig.news/kristoff/cross-compile-a-c-c-project-with-zig-3599).
- `cmake/<triple>.cmake` — one-line per-target files (for example
  `x86_64-linux-gnu.cmake`) that include the shared toolchain. The
  triple is inferred from the file name.
- `cmake/zig-cc`, `zig-c++`, `zig-ar`, `zig-ranlib`, `zig-rc` —
  one-line shims forwarding to `zig cc|c++|ar|ranlib|rc`, plus
  `.cmd` variants for Windows hosts.
- Dependencies come from Zig packages in `build.zig.zon`
  ([allyourcodebase/zlib](https://github.com/allyourcodebase/zlib)
  and
  [allyourcodebase/openssl](https://github.com/allyourcodebase/openssl)).
  `build.zig` builds them for the triple and installs headers and
  libraries under `zig-out/` for CMake. There are no shell scripts.
- `vendor/td/` — pinned TDLib checkout (generated, git-ignored).
- `out/<triple>/` — per-target build trees (generated, git-ignored).

The TDLib revision comes from `source.revision` in
`../native_prebuilt.yaml`, the same pin the Dart package uses.
Update that pin with `tool/update_tdlib.dart` as usual and this
project follows.

## Build

```sh
zig build -Dcross-target=x86_64-linux-gnu
zig build -Dcross-target=x86_64-windows-gnu
```

Requirements: `zig` (0.16+), `cmake`, `ninja` or make, `gperf`,
`git`, and whatever `TD_GENERATE_SOURCE_FILES` needs on the host.
Cross targets build TLS/zlib with Zig (see `build.zig.zon`):
LibreSSL provides the OpenSSL API on Windows/macOS/Linux, and the
OpenSSL package is used on Android/iOS. Linux also uses
Zig-built LibreSSL/zlib. Note: Zig ships no Android Bionic
headers, so Android targets need an NDK sysroot (future work).

## Status

- [x] Project scaffold (`zig build` entry, toolchain, shims)
- [x] `x86_64-linux-gnu` end-to-end build of `libtdjson` (verified
      ELF exports `td_json_client_create`, links Zig-built
      LibreSSL/zlib)
- [x] OpenSSL/zlib as Zig package dependencies (built per triple)
- [x] `x86_64-windows-gnu` end-to-end build from a Linux host
      (verified PE32+ `libtdjson.dll` with `td_json_*` exports;
      OpenSSL API supplied by LibreSSL, see `build.zig` notes)
- [x] CI experiment: `.github/workflows/zig-build.yml` builds
      Linux/Windows/macOS with Zig on one Linux host (all passing
      in CI). Android and iOS stay on the proven `native_prebuilt`
      SDK recipes: Zig bundles no Bionic/iOS headers, its OpenSSL
      recipes assume glibc/x86_64, and Apple SDK headers hit
      nullability errors under the Zig frontend. See the
      `feat/zig-ci` PR stacked on the release PR.
- [x] `aarch64-linux-gnu` end-to-end build from an x86_64 host
      (verified ARM `libtdjson.so` with `td_json_*` exports)
- [x] `aarch64-macos-none` in CI as `macos-arm64`
- [ ] Android (`aarch64-linux-android`, ...) with Zig (needs NDK
      sysroot wiring for dependency compiles; CI uses native recipes)
- [x] Feed `out/<triple>/` artifacts into the Dart package
      `binary/<target>/` bundles: the `zig-build` CI workflow stages
      them for the package job (Android/iOS native recipes stage
      the same layout)

## Roadmap notes

- The `zig-cc`/`zig-c++` shims drop TDLib's `-Wl,--exclude-libs,ALL`
  link flag because Zig's linker rejects `--exclude-libs`. Symbol
  hiding is relaxed; the `td_*` C API exports are unaffected.
- Output is unstripped (large). Strip before bundling for release,
  as the `native_prebuilt` recipes do.

- Android and iOS targets need sysroot/NDK and Apple SDK handling
  on top of the toolchain file. Recipes in `../native_prebuilt.yaml`
  show the flags those platforms currently require.
- For fast rebuilds, keep `sccache` available; the build script
  enables it automatically when found.
- Once every target builds here, CI can collapse from eight
  native runners to one Zig host.
