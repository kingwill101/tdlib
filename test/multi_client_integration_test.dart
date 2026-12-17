import 'dart:async';
import 'dart:io';

import 'package:tdlib2/td_api.dart' as td;
import 'package:tdlib2/td_client.dart';
import 'package:test/test.dart';

/// Integration tests driving the real `libtdjson` through the
/// code-asset bindings, like `tdjson_native_test.dart`.

td.SetTdlibParameters testParams(String databaseDirectory) =>
    td.SetTdlibParameters(
      useTestDc: true,
      databaseDirectory: databaseDirectory,
      filesDirectory: '$databaseDirectory-files',
      databaseEncryptionKey: '',
      useFileDatabase: true,
      useChatInfoDatabase: true,
      useMessageDatabase: true,
      useSecretChats: true,
      apiId: 12345,
      apiHash: '0' * 32,
      systemLanguageCode: 'en',
      deviceModel: 'test',
      systemVersion: '',
      applicationVersion: '1.0.0',
    );

/// Starts [client] on [databaseDirectory] and polls until TDLib leaves
/// `authorizationStateWaitTdlibParameters`.
Future<td.AuthorizationState> startClient(
  Client client,
  String databaseDirectory,
) async {
  await client.initialize();
  await client
      .send<td.Ok>(testParams(databaseDirectory))
      .timeout(const Duration(seconds: 30));
  final stopwatch = Stopwatch()..start();
  while (stopwatch.elapsed < const Duration(seconds: 30)) {
    final state = await client
        .send<td.AuthorizationState>(td.GetAuthorizationState())
        .timeout(const Duration(seconds: 30));
    if (state is! td.AuthorizationStateWaitTdlibParameters) return state;
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  throw TimeoutException(
    'authorization state stuck at authorizationStateWaitTdlibParameters',
  );
}

Future<Client> createStartedClient(String databaseDirectory) async {
  final client = Client.create();
  await startClient(client, databaseDirectory);
  return client;
}

void main() {
  group('multiple TDLib clients (real libtdjson)', () {
    late Directory base;
    late String dirA;
    late String dirB;

    setUp(() {
      base = Directory.systemTemp.createTempSync('tdlib_multi_test_');
      dirA = '${base.path}/dbA';
      dirB = '${base.path}/dbB';
      Directory(dirA).createSync(recursive: true);
      Directory(dirB).createSync(recursive: true);
    });

    tearDown(() {
      if (base.existsSync()) base.deleteSync(recursive: true);
    });

    test('two clients with distinct directories run concurrently', () async {
      final first = Client.create();
      addTearDown(first.destroy);
      final firstState = await startClient(first, dirA);
      expect(firstState, isA<td.AuthorizationStateWaitPhoneNumber>());

      final second = Client.create();
      addTearDown(second.destroy);
      final secondState = await startClient(second, dirB);
      expect(secondState, isA<td.AuthorizationStateWaitPhoneNumber>());

      // The first client is unaffected by the second one.
      final again = await first.send<td.AuthorizationState>(
        td.GetAuthorizationState(),
      );
      expect(again, isA<td.AuthorizationStateWaitPhoneNumber>());
    });

    test(
      'shared manager runs two handles on one directory concurrently',
      () async {
        final manager = SharedClientManager();
        var createCount = 0;
        Future<Client> create() async {
          createCount++;
          return createStartedClient(dirA);
        }

        final first = await manager.acquire(
          databaseDirectory: dirA,
          create: create,
        );
        addTearDown(first.destroy);
        final second = await manager.acquire(
          databaseDirectory: dirA,
          create: create,
        );
        addTearDown(second.destroy);

        expect(createCount, 1);

        final firstState = await first.send<td.AuthorizationState>(
          td.GetAuthorizationState(),
        );
        final secondState = await second.send<td.AuthorizationState>(
          td.GetAuthorizationState(),
        );
        expect(firstState, isA<td.AuthorizationStateWaitPhoneNumber>());
        expect(secondState, isA<td.AuthorizationStateWaitPhoneNumber>());

        // Releasing one handle keeps the other fully functional.
        first.destroy();
        final afterRelease = await second.send<td.AuthorizationState>(
          td.GetAuthorizationState(),
        );
        expect(afterRelease, isA<td.AuthorizationStateWaitPhoneNumber>());
      },
    );

    test(
      'second plain client on same directory fails fast with clear error',
      () async {
        final first = Client.create();
        addTearDown(first.destroy);
        await startClient(first, dirA);

        final second = Client.create();
        addTearDown(second.destroy);
        await second.initialize();

        final stopwatch = Stopwatch()..start();
        await expectLater(
          second.send<td.Ok>(testParams(dirA)),
          throwsA(
            predicate(
              (Object error) => error.toString().contains('already in use'),
              'duplicate directory error',
            ),
          ),
        );
        // Native TDLib would retry the binlog lock for ~10s; the wrapper
        // must reject the duplicate immediately instead.
        expect(stopwatch.elapsed, lessThan(const Duration(seconds: 5)));
      },
    );
  });
}
