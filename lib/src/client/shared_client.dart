import 'dart:async';

import '../../td_api.dart';
import 'client.dart';
import 'database_directory.dart';
import 'td_error.dart' as client_error;

/// Shares one underlying [Client] between several handles opened for the
/// same TDLib `databaseDirectory`.
///
/// TDLib allows only one client per database directory: the native library
/// locks `<database_directory>/td.binlog`, so a second `Client.create()`
/// pointed at the same directory blocks for ~10 seconds retrying the lock
/// and then fails with "Can't lock file ... already in use". Code that
/// needs short-lived clients for one-off work (for example a fresh client
/// per file download) should therefore acquire handles from a manager
/// instead of creating native clients:
///
/// ```dart
/// final manager = SharedClientManager();
/// final client = await manager.acquire(
///   databaseDirectory: dbDir,
///   create: () async {
///     final client = Client.create();
///     await client.initialize();
///     await client.send(SetTdlibParameters(...databaseDirectory: dbDir...));
///     return client;
///   },
/// );
/// await client.send(...);
/// client.destroy(); // releases this handle only
/// ```
///
/// The first [acquire] for a directory runs the `create` callback (exactly
/// once, even under concurrent acquires); later acquires for the same
/// directory return handles to the same underlying client. The underlying
/// client is destroyed when its last handle is released. Distinct
/// directories get distinct clients, which may run concurrently.
///
/// [Client.updates] of a handle is the shared client's update stream:
/// every handle observes the same events for as long as the underlying
/// client lives. Handles are lightweight views — call [Client.destroy] on
/// a handle to release it; using a released handle throws a `TdError`.
final class SharedClientManager {
  final Map<String, _SharedEntry> _entries = {};

  /// Returns a handle to the shared client for [databaseDirectory],
  /// creating it via [create] when none is currently alive for that
  /// directory.
  ///
  /// [create] must return an initialized client whose
  /// `SetTdlibParameters.databaseDirectory` is [databaseDirectory]
  /// (compared with the wrapper's lexical path normalization).
  Future<Client> acquire({
    required String databaseDirectory,
    required Future<Client> Function() create,
  }) async {
    final key = normalizeDatabaseDirectory(databaseDirectory);
    var entry = _entries[key];
    if (entry == null) {
      entry = _SharedEntry(create());
      _entries[key] = entry;
    }
    final sharedEntry = entry;
    sharedEntry.refCount++;

    final Client client;
    try {
      client = await sharedEntry.clientFuture;
    } catch (_) {
      sharedEntry.refCount--;
      if (sharedEntry.refCount <= 0 && identical(_entries[key], sharedEntry)) {
        _entries.remove(key);
      }
      rethrow;
    }

    return _SharedClientHandle(
      client,
      onRelease: () {
        sharedEntry.refCount--;
        if (sharedEntry.refCount <= 0) {
          if (identical(_entries[key], sharedEntry)) {
            _entries.remove(key);
          }
          client.destroy();
        }
      },
    );
  }
}

final class _SharedEntry {
  _SharedEntry(this.clientFuture);

  final Future<Client> clientFuture;
  int refCount = 0;
}

final class _SharedClientHandle implements Client {
  _SharedClientHandle(this._client, {required this.onRelease});

  final Client _client;
  final void Function() onRelease;
  bool _released = false;

  void _ensureActive() {
    if (_released) {
      throw client_error.TdError(
        'This shared-client handle was already released. '
        'Acquire a new handle with SharedClientManager.acquire().',
      );
    }
  }

  @override
  Stream<TdObject> get updates {
    _ensureActive();
    return _client.updates;
  }

  @override
  Future<void> initialize({Iterable<TdFunction> beforeReceive = const []}) {
    _ensureActive();
    return _client.initialize(beforeReceive: beforeReceive);
  }

  @override
  Future<T> send<T extends TdObject>(TdFunction function) {
    _ensureActive();
    return _client.send<T>(function);
  }

  @override
  T execute<T extends TdObject>(TdFunction function) {
    _ensureActive();
    return _client.execute<T>(function);
  }

  @override
  void destroy() {
    if (_released) return;
    _released = true;
    onRelease();
  }
}
