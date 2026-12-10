# tdlib2

Dart bindings for [TDLib](https://github.com/tdlib/td) with native prebuilts and source-build fallback.

This repository is a continuation of:

- [tdlib-generator](https://github.com/ivk1800/tdlib-generator)
- [tdlib-dart](https://github.com/ivk1800/tdlib-dart)

The packages were combined here and rewritten in some areas.

## Contents

- [Features](#features)
- [Install](#install)
- [Quick start](#quick-start)
- [Prebuilt binaries](#prebuilt-binaries)
- [Build from source](#build-from-source)
- [Build and publish in CI](#build-and-publish-in-ci)
- [Development](#development)

## Features

- generated TDLib schema bindings
- FFI client for `tdjson`
- native prebuilt resolution via `native_prebuilt`
- source fallback for local and platform-specific builds
- support for Android, Linux, Windows, macOS, and iOS

## Install

```yaml
dependencies:
  tdlib2: ^1.8.71
```


## Quick start

```dart
import 'package:tdlib2/td_api.dart' as td;
import 'package:tdlib2/td_client.dart';

Future<void> main() async {
  final client = Client.create();

  client.updates.listen((event) {
    print(event.toJson());
  });

  await client.initialize();

  final result = client.execute<td.Ok>(
    td.SetLogVerbosityLevel(newVerbosityLevel: 0),
  );
  print(result.toJson());
}
```

## Prebuilt binaries

The pub package ships TDLib under `binary/<target>/`. For example, the Linux x64 hook registers `binary/linux-x64/libtdjson.so` for the bindings in `lib/src/client/platform/io/tdjson_native.dart`. Installed packages use the bundled file directly.

The release matrix covers Linux x64, Windows x64, macOS arm64, iOS arm64 devices, and Android arm, arm64, ia32 and x64.

## Build from source

To force a source build instead of using the packaged prebuilt, add this to the consuming package’s `pubspec.yaml`:

```yaml
hooks:
  user_defines:
    tdlib2:
      build_from_source: true
```

That is useful when developing TDLib itself or when you need a local rebuild for a platform.

## Build and publish in CI

The `Prebuilt` workflow (`.github/workflows/prebuilt.yml`) builds each target on its native runner using the existing CMake recipes in `native_prebuilt.yaml`. Each job runs the equivalent of:

```sh
dart pub get --no-example
dart --packages=.dart_tool/package_config.json tool/native_prebuilt.dart bundle --target linux-x64
```

Use the target label for your runner. The command fetches the pinned TDLib source and writes one library under `binary/<target>/`. A fresh source checkout also needs the native tools and dependencies installed by the corresponding build job. The package hook uses `nativePrebuiltBuild(args, bundledDirectory: 'binary')` and falls back to the pinned source when a library is missing.

Pull requests, pushes to main, and manual runs assemble all eight artifacts, invoke TDLib on Linux, and dry-run the pub package. To publish, set a new package version and push the matching `vX.Y.Z` tag. The tag workflow calls `prebuilt.yml`, waits for its checks, and downloads the binaries from that same run for publication. Configure pub.dev automated publishing for this repository and tag pattern.

The declarative recipes in `native_prebuilt.yaml` supersede the legacy Android builder. They use Liquid variables for the OpenSSL revision, Android API level, and iOS deployment target. The Android toolchain resolver supplies the ABI, STL, platform, and NDK toolchain; each recipe supplies its OpenSSL path. See the [native_prebuilt build-step reference](https://pub.dev/packages/native_prebuilt/versions/0.6.1#build-steps).

## Development

```bash
dart pub get
dart test
dart analyze
```
