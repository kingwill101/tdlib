#!/bin/sh
# Build libtdjson for one Zig target triple using CMake + Zig compilers.
#
# Usage: scripts/build-target.sh <triple> [build-type]
#   triple     Zig target, e.g. x86_64-linux-gnu (default)
#   build-type CMake build type (default Release)
#
# The TDLib revision is read from the pinned source.revision in
# ../../native_prebuilt.yaml so this experiment always builds the
# same TDLib as the Dart package. Output lands in ../out/<triple>/.
set -eu

TRIPLE=${1:-x86_64-linux-gnu}
BUILD_TYPE=${2:-Release}

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ZIG_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
REPO_DIR=$(CDPATH= cd -- "$ZIG_DIR/.." && pwd)
SRC_DIR="$ZIG_DIR/vendor/td"
OUT_DIR="$ZIG_DIR/out/$TRIPLE"

REV=$(grep -m1 '^  revision: ' "$REPO_DIR/native_prebuilt.yaml" | awk '{print $2}')
if [ -z "$REV" ]; then
  echo "error: could not read pinned TDLib revision from native_prebuilt.yaml" >&2
  exit 1
fi

# Fetch the pinned TDLib source once, then reuse it for every target.
if [ ! -d "$SRC_DIR/.git" ]; then
  mkdir -p "$(dirname "$SRC_DIR")"
  git clone --filter=blob:none --no-checkout https://github.com/tdlib/td.git "$SRC_DIR"
fi
git -C "$SRC_DIR" fetch --depth 1 origin "$REV" 2>/dev/null || git -C "$SRC_DIR" fetch origin
git -C "$SRC_DIR" checkout -q "$REV"

TOOLCHAIN_FILE="$ZIG_DIR/cmake/$TRIPLE.cmake"
if [ ! -f "$TOOLCHAIN_FILE" ]; then
  echo "error: no toolchain file for target $TRIPLE (looked for $TOOLCHAIN_FILE)" >&2
  echo "available targets:" >&2
  ls "$ZIG_DIR/cmake"/*.cmake | xargs -n1 basename | grep -v zig-toolchain >&2
  exit 1
fi

# CMake cannot switch toolchain files in an existing build tree.
# Wipe the build dir when the cached toolchain differs (e.g. after
# migrating this script to per-triple files from zig-cross).
CACHE_FILE="$OUT_DIR/build/CMakeCache.txt"
if [ -f "$CACHE_FILE" ] && ! grep -q "CMAKE_TOOLCHAIN_FILE[^=]*=$TOOLCHAIN_FILE" "$CACHE_FILE"; then
  echo "toolchain changed, wiping stale build dir: $OUT_DIR/build"
  rm -rf "$OUT_DIR/build"
fi

# Phase 1: generate sources with host tools when needed. Cross
# builds cannot run TDLib's generators (gperf tables, TL codegen),
# so they must exist in the source tree first. This mirrors the
# TD_GENERATE_SOURCE_FILES flow in native_prebuilt.yaml recipes.
GEN_MARKER="$SRC_DIR/tdutils/generate/auto/mime_type_to_extension.cpp"
if [ ! -f "$GEN_MARKER" ]; then
  GEN_DIR="$ZIG_DIR/out/host-gen"
  echo "generating TDLib sources with host tools -> $GEN_DIR"
  env -u CC -u CXX cmake -S "$SRC_DIR" -B "$GEN_DIR" \
    -DCMAKE_BUILD_TYPE="$BUILD_TYPE" \
    -DTD_GENERATE_SOURCE_FILES=ON
  cmake --build "$GEN_DIR" --target prepare_cross_compiling -j"$(nproc)"
fi

# Use sccache when present so rebuilds across targets stay fast.
LAUNCHER_ARGS=""
if command -v sccache >/dev/null 2>&1; then
  LAUNCHER_ARGS="-DCMAKE_C_COMPILER_LAUNCHER=sccache -DCMAKE_CXX_COMPILER_LAUNCHER=sccache"
fi

# shellcheck disable=SC2086
cmake -S "$SRC_DIR" -B "$OUT_DIR/build" \
  -DCMAKE_TOOLCHAIN_FILE="$TOOLCHAIN_FILE" \
  -DCMAKE_BUILD_TYPE="$BUILD_TYPE" \
  -DCMAKE_INSTALL_PREFIX="$OUT_DIR/install" \
  $LAUNCHER_ARGS

cmake --build "$OUT_DIR/build" --target tdjson -j"$(nproc)"

echo "libtdjson for $TRIPLE:"
find "$OUT_DIR/build" -name 'libtdjson.*' -o -name 'tdjson.dll' | head -n 5
