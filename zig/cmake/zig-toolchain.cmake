# Shared Zig CMake toolchain. Adapted from mrexodia/zig-cross:
# https://github.com/mrexodia/zig-cross (see README credits).
#
# Include this from a per-triple file named <arch>-<os>-<abi>.cmake,
# e.g. x86_64-linux-gnu.cmake containing one line:
#   include(${CMAKE_CURRENT_LIST_DIR}/zig-toolchain.cmake)
# The triple is inferred from that file's name, or set ZIG_TARGET
# explicitly with -DZIG_TARGET=<arch>-<os>-<abi>.

include_guard()

if(CMAKE_GENERATOR MATCHES "Visual Studio")
  message(FATAL_ERROR "Visual Studio generator not supported, use: cmake -G Ninja")
endif()

if(NOT DEFINED ZIG_TARGET)
  get_filename_component(PARENT_LIST_DIR "${CMAKE_PARENT_LIST_FILE}" DIRECTORY)
  string(FIND "${CMAKE_CURRENT_LIST_DIR}" "${PARENT_LIST_DIR}" POS)
  if(POS EQUAL 0)
    get_filename_component(ZIG_TARGET "${CMAKE_PARENT_LIST_FILE}" NAME_WLE)
  endif()
endif()

# try_compile children must inherit an explicitly selected target;
# filename inference alone does not re-run for them.
list(APPEND CMAKE_TRY_COMPILE_PLATFORM_VARIABLES ZIG_TARGET)

if(NOT ZIG_TARGET MATCHES "^([a-zA-Z0-9_]+)-([a-zA-Z0-9_]+)-([a-zA-Z0-9_.]+)$")
  message(FATAL_ERROR "Expected ZIG_TARGET=<arch>-<os>-<abi>, got: ${ZIG_TARGET}")
endif()

set(ZIG_ARCH "${CMAKE_MATCH_1}")
set(ZIG_OS "${CMAKE_MATCH_2}")
set(ZIG_ABI "${CMAKE_MATCH_3}")

if(ZIG_OS STREQUAL "linux")
  # Android triples (aarch64-linux-android) also land here for now.
  # True Android builds need CMAKE_SYSTEM_NAME=Android plus NDK
  # sysroot handling; see native_prebuilt.yaml recipes.
  set(CMAKE_SYSTEM_NAME "Linux")
  # Debian multiarch: zig cc does not report -print-multiarch, so
  # tell find_library where system libraries live.
  if(NOT ZIG_ABI STREQUAL "android")
    set(CMAKE_LIBRARY_ARCHITECTURE "${ZIG_ARCH}-${ZIG_OS}-${ZIG_ABI}")
  endif()
elseif(ZIG_OS STREQUAL "windows")
  set(CMAKE_SYSTEM_NAME "Windows")
elseif(ZIG_OS STREQUAL "macos" OR ZIG_OS STREQUAL "ios")
  set(CMAKE_SYSTEM_NAME "Darwin")
elseif(ZIG_OS STREQUAL "freestanding")
  set(CMAKE_SYSTEM_NAME "Generic")
else()
  message(FATAL_ERROR "Unknown OS in triple ${ZIG_TARGET}: ${ZIG_OS}")
endif()

# Setting CMAKE_SYSTEM_NAME makes CMAKE_CROSSCOMPILING true even
# when target == host. That is fine here: build.zig runs TDLib's
# host generation (prepare_cross_compiling) before configuring, so
# generated sources already exist when this toolchain is loaded.
set(CMAKE_SYSTEM_PROCESSOR "${ZIG_ARCH}")

if(CMAKE_HOST_WIN32)
  set(SCRIPT_SUFFIX ".cmd")
else()
  set(SCRIPT_SUFFIX "")
endif()

# Compiler-plus-args form: the target travels with the compiler, so
# the shims stay one-liners and clangd can query the zig driver.
# TD_SYSROOT (set from -Dsysroot by build.zig) points zig cc at SDK
# headers Zig does not bundle (Android NDK, Apple SDKs).
set(TD_SYSROOT_ARGS "")
if(DEFINED ENV{TD_SYSROOT})
  set(TD_SYSROOT_ARGS --sysroot=$ENV{TD_SYSROOT})
endif()
set(CMAKE_C_COMPILER "${CMAKE_CURRENT_LIST_DIR}/zig-cc${SCRIPT_SUFFIX}" -target "${ZIG_TARGET}" ${TD_SYSROOT_ARGS})
set(CMAKE_CXX_COMPILER "${CMAKE_CURRENT_LIST_DIR}/zig-c++${SCRIPT_SUFFIX}" -target "${ZIG_TARGET}" ${TD_SYSROOT_ARGS})
set(CMAKE_AR "${CMAKE_CURRENT_LIST_DIR}/zig-ar${SCRIPT_SUFFIX}")
set(CMAKE_RANLIB "${CMAKE_CURRENT_LIST_DIR}/zig-ranlib${SCRIPT_SUFFIX}")
set(CMAKE_RC_COMPILER "${CMAKE_CURRENT_LIST_DIR}/zig-rc${SCRIPT_SUFFIX}")

# Cross builds cannot run try_run probes.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Host tools (gperf, etc.) must stay findable on the build machine.
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE BOTH)

# With an SDK sysroot, target dependency searches must resolve
# inside the SDK, never against incompatible host installations.
if(DEFINED ENV{TD_SYSROOT})
  set(CMAKE_SYSROOT "$ENV{TD_SYSROOT}")
  set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
endif()
