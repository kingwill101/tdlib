import 'dart:async';

import 'package:tdlib2/src/client/td_error.dart';
import 'package:tdlib2/td_api.dart' as td;
import 'package:tdlib2/td_client.dart';
import 'package:test/test.dart';

/// Minimal [Client] double for manager tests.
final class FakeClient implements Client {
  int destroyCount = 0;
  int sendCount = 0;

  @override
  Stream<td.TdObject> get updates => const Stream.empty();

  @override
  Future<void> initialize({
    Iterable<td.TdFunction> beforeReceive = const [],
  }) async {}

  @override
  Future<T> send<T extends td.TdObject>(td.TdFunction function) async {
    sendCount++;
    return td.Ok() as T;
  }

  @override
  T execute<T extends td.TdObject>(td.TdFunction function) => td.Ok() as T;

  @override
  void destroy() {
    destroyCount++;
  }
}

void main() {
  group('SharedClientManager', () {
    late SharedClientManager manager;

    setUp(() {
      manager = SharedClientManager();
    });

    test('shares one client between handles for the same directory', () async {
      var createCount = 0;
      Future<Client> create() async {
        createCount++;
        return FakeClient();
      }

      final first = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_a',
        create: create,
      );
      final second = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_a',
        create: create,
      );

      expect(createCount, 1);
      await first.send<td.Ok>(td.GetAuthorizationState());
      await second.send<td.Ok>(td.GetAuthorizationState());

      first.destroy();
      // Releasing one handle must not destroy the shared client.
      await second.send<td.Ok>(td.GetAuthorizationState());

      second.destroy();
    });

    test('creates distinct clients for distinct directories', () async {
      var createCount = 0;
      Future<Client> create() async {
        createCount++;
        return FakeClient();
      }

      final first = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_b1',
        create: create,
      );
      final second = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_b2',
        create: create,
      );

      expect(createCount, 2);
      first.destroy();
      second.destroy();
    });

    test(
      'destroys the underlying client when the last handle releases',
      () async {
        final fake = FakeClient();
        final first = await manager.acquire(
          databaseDirectory: '/tmp/tdlib_shared_test_c',
          create: () async => fake,
        );
        final second = await manager.acquire(
          databaseDirectory: '/tmp/tdlib_shared_test_c',
          create: () async => FakeClient(),
        );

        first.destroy();
        expect(fake.destroyCount, 0);
        second.destroy();
        expect(fake.destroyCount, 1);
      },
    );

    test('concurrent acquires share a single in-flight creation', () async {
      var createCount = 0;
      final gate = Completer<void>();
      Future<Client> create() async {
        createCount++;
        await gate.future;
        return FakeClient();
      }

      final pendingFirst = manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_d',
        create: create,
      );
      final pendingSecond = manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_d',
        create: create,
      );
      gate.complete();

      final first = await pendingFirst;
      final second = await pendingSecond;
      expect(createCount, 1);
      first.destroy();
      second.destroy();
    });

    test('normalizes directory spellings to the same shared client', () async {
      var createCount = 0;
      Future<Client> create() async {
        createCount++;
        return FakeClient();
      }

      final first = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_e/',
        create: create,
      );
      final second = await manager.acquire(
        databaseDirectory: '/tmp/./tdlib_shared_test_e',
        create: create,
      );

      expect(createCount, 1);
      first.destroy();
      second.destroy();
    });

    test('releasing a handle twice destroys the client only once', () async {
      final fake = FakeClient();
      final handle = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_f',
        create: () async => fake,
      );

      handle.destroy();
      handle.destroy();
      expect(fake.destroyCount, 1);
    });

    test('using a released handle fails', () async {
      final handle = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_g',
        create: () async => FakeClient(),
      );
      handle.destroy();

      expect(
        () => handle.send<td.Ok>(td.GetAuthorizationState()),
        throwsA(isA<TdError>()),
      );
      expect(
        () => handle.execute<td.Ok>(td.GetAuthorizationState()),
        throwsA(isA<TdError>()),
      );
    });

    test('a failed creation does not poison later acquires', () async {
      var attempts = 0;
      Future<Client> create() async {
        attempts++;
        if (attempts == 1) throw StateError('boom');
        return FakeClient();
      }

      await expectLater(
        manager.acquire(
          databaseDirectory: '/tmp/tdlib_shared_test_h',
          create: create,
        ),
        throwsStateError,
      );

      final handle = await manager.acquire(
        databaseDirectory: '/tmp/tdlib_shared_test_h',
        create: create,
      );
      expect(attempts, 2);
      handle.destroy();
    });
  });
}
