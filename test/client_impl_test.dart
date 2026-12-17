import 'dart:async';

import 'package:tdlib2/src/client/client_impl.dart';
import 'package:tdlib2/src/client/platform/platform.dart';
import 'package:tdlib2/src/client/td_error.dart';
import 'package:tdlib2/td_api.dart' as td;
import 'package:test/test.dart';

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

/// In-memory [Platform] that answers every send with an `ok` response.
final class FakePlatform implements Platform {
  final StreamController<Event> _controller =
      StreamController<Event>.broadcast();

  bool initialized = false;
  bool destroyed = false;
  final List<Map<String, dynamic>> sentFunctions = [];

  /// Event emitted synchronously from [initialize], like TDLib's first
  /// `updateAuthorizationState` (waitTdlibParameters) emitted during client
  /// startup drain.
  td.TdObject? emitOnInitialize;

  @override
  Stream<Event> get events => _controller.stream;

  @override
  Future<void> initialize({
    Iterable<Map<String, dynamic>> beforeReceive = const [],
  }) async {
    initialized = true;
    final object = emitOnInitialize;
    if (object != null) {
      _controller.add(Event(object: object, extra: null));
    }
  }

  @override
  void send({required Map<String, dynamic> function}) {
    sentFunctions.add(function);
    final extra = function['@extra'] as int?;
    scheduleMicrotask(() {
      if (!_controller.isClosed) {
        _controller.add(Event(object: td.Ok(), extra: extra));
      }
    });
  }

  @override
  Map<String, dynamic> execute({required Map<String, dynamic> function}) {
    sentFunctions.add(function);
    return td.Ok().toJson();
  }

  @override
  void destroy() {
    destroyed = true;
    _controller.close();
  }
}

void main() {
  group('duplicate database_directory detection', () {
    test('second client with same directory in beforeReceive fails fast '
        'without initializing its platform', () async {
      const dir = '/tmp/tdlib_dup_test_a';
      final firstPlatform = FakePlatform();
      final first = ClientImpl(platform: firstPlatform);
      addTearDown(first.destroy);
      await first.initialize(beforeReceive: [testParams(dir)]);

      final secondPlatform = FakePlatform();
      final second = ClientImpl(platform: secondPlatform);
      addTearDown(second.destroy);

      await expectLater(
        second.initialize(beforeReceive: [testParams(dir)]),
        throwsA(
          isA<TdError>().having(
            (e) => e.message,
            'message',
            contains('already in use'),
          ),
        ),
      );
      expect(secondPlatform.initialized, isFalse);
    });

    test('second client sending same directory fails fast '
        'without calling its platform send', () async {
      const dir = '/tmp/tdlib_dup_test_b';
      final first = ClientImpl(platform: FakePlatform());
      addTearDown(first.destroy);
      await first.initialize();
      await first.send<td.Ok>(testParams(dir));

      final secondPlatform = FakePlatform();
      final second = ClientImpl(platform: secondPlatform);
      addTearDown(second.destroy);
      await second.initialize();

      await expectLater(
        second.send<td.Ok>(testParams(dir)),
        throwsA(isA<TdError>()),
      );
      expect(secondPlatform.sentFunctions, isEmpty);

      expect(
        () => second.execute<td.Ok>(testParams(dir)),
        throwsA(isA<TdError>()),
      );
      expect(secondPlatform.sentFunctions, isEmpty);
    });

    test('distinct directories can be claimed concurrently', () async {
      final first = ClientImpl(platform: FakePlatform());
      final second = ClientImpl(platform: FakePlatform());
      addTearDown(first.destroy);
      addTearDown(second.destroy);

      await first.initialize(
        beforeReceive: [testParams('/tmp/tdlib_dup_test_c1')],
      );
      await second.initialize(
        beforeReceive: [testParams('/tmp/tdlib_dup_test_c2')],
      );
    });

    test(
      'directory can be claimed again after the owner is destroyed',
      () async {
        const dir = '/tmp/tdlib_dup_test_d';
        final first = ClientImpl(platform: FakePlatform());
        await first.initialize(beforeReceive: [testParams(dir)]);
        first.destroy();

        final second = ClientImpl(platform: FakePlatform());
        addTearDown(second.destroy);
        await second.initialize(beforeReceive: [testParams(dir)]);
      },
    );

    test('same client may resend its own parameters', () async {
      const dir = '/tmp/tdlib_dup_test_e';
      final client = ClientImpl(platform: FakePlatform());
      addTearDown(client.destroy);
      await client.initialize();
      await client.send<td.Ok>(testParams(dir));
      await client.send<td.Ok>(testParams(dir));
    });

    test('equivalent directory spellings collide', () async {
      final first = ClientImpl(platform: FakePlatform());
      addTearDown(first.destroy);
      await first.initialize();
      await first.send<td.Ok>(testParams('/tmp/tdlib_dup_test_f'));

      final second = ClientImpl(platform: FakePlatform());
      addTearDown(second.destroy);
      await second.initialize();

      await expectLater(
        second.send<td.Ok>(testParams('/tmp/./tdlib_dup_test_f/')),
        throwsA(isA<TdError>()),
      );
    });
  });

  group('ClientImpl updates', () {
    test(
      'delivers updates emitted synchronously during platform initialize',
      () async {
        final platform = FakePlatform()
          ..emitOnInitialize = td.UpdateAuthorizationState(
            authorizationState: td.AuthorizationStateWaitTdlibParameters(),
          );
        final client = ClientImpl(platform: platform);
        addTearDown(client.destroy);

        final firstUpdate = client.updates.first;
        await client.initialize();

        final update = await firstUpdate.timeout(const Duration(seconds: 5));
        expect(update, isA<td.UpdateAuthorizationState>());
      },
    );
  });
}
