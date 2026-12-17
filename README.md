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
- [Multiple clients](#multiple-clients)
- [Not blocking the UI](#not-blocking-the-ui)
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
  tdlib2: ^1.8.72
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

## Multiple clients

TDLib locks `<database_directory>/td.binlog`, so only one native client may
use a given `database_directory` at a time. Sharing one directory between
two native clients is not possible (the second one would wait ~10 seconds
for TDLib's lock retry loop and then fail with "Can't lock file ... already
in use"). There are two supported ways to run more than one client:

- **Distinct directories, concurrently.** Each account gets its own
  `databaseDirectory` (and `filesDirectory`), and each `Client.create()`
  runs independently in the same process. This is the mode to use for
  multiple accounts.
- **One directory, shared client.** When short-lived tasks (for example a
  fresh client per file download) all need the same account, acquire
  handles from `SharedClientManager` instead of creating new native
  clients. The first acquire for a directory creates the underlying client
  once; later acquires return handles to it, and the client is destroyed
  when the last handle is released:

```dart
final manager = SharedClientManager();
final client = await manager.acquire(
  databaseDirectory: dbDir,
  create: () async {
    final client = Client.create();
    await client.initialize();
    await client.send(td.SetTdlibParameters(
      // ... databaseDirectory: dbDir ...
    ));
    return client;
  },
);
await client.send(td.GetCurrentState());
client.destroy(); // releases this handle; other handles keep working
```

A second plain `Client.create()` that sends `setTdlibParameters` with a
`databaseDirectory` already owned by a live client in the same process
fails immediately with a `TdError` explaining the conflict, instead of
waiting on TDLib's lock. The check is per process: a second *process*
pointed at the same directory still hits TDLib's own lock error, so give
each process its own directory or funnel its work through one process.

## Not blocking the UI

TDLib does its network and database work on its own native threads, and
the client's receive loop is non-blocking and time-boxed, so awaiting
`send()` does not stall a Flutter UI isolate. Two things can still stall
it: `execute()`, which runs synchronously on the calling isolate (use it
only for the small pure helpers the schema marks "can be called
synchronously", and `send()` for everything else), and update listeners,
which run on the isolate that receives them — keep `updates` handlers
cheap and defer heavy work.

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
