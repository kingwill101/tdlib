import 'dart:async';

import 'package:rxdart/rxdart.dart';
import 'package:tdlib2/src/client/platform/platform.dart';
import 'package:tdlib2/td_api.dart';

import 'td_error.dart' as client_error;
import 'client.dart';
import 'database_directory.dart';
import 'td_function_exception.dart';

final class ClientImpl implements Client {
  /// Live clients by normalized `database_directory`.
  ///
  /// TDLib locks `<database_directory>/td.binlog`, so only one native
  /// client may use a given directory at a time — in this process or any
  /// other. Claiming a directory here lets a duplicate `Client.create()`
  /// fail immediately with a clear error instead of waiting ~10 seconds
  /// for TDLib's lock retry loop to give up.
  static final Map<String, ClientImpl> _clientsByDatabaseDirectory = {};

  Platform? _platform;
  String? _databaseDirectory;
  int _extraCount = 0;
  StreamSubscription<Event>? _eventsSubscription;
  final PublishSubject<TdObject> _updatesSubject = PublishSubject<TdObject>();

  _ClientState _state = _ClientState.created;

  final PublishSubject<Event> _rawResultsSubject = PublishSubject<Event>();

  // ignore: prefer_initializing_formals
  ClientImpl({required Platform platform}) : _platform = platform;

  @override
  Stream<TdObject> get updates => _updatesSubject;

  @override
  Future<T> send<T extends TdObject>(TdFunction function) async {
    assert(_state == _ClientState.initialized);

    if (function is SetTdlibParameters) {
      _claimDatabaseDirectory(function.databaseDirectory);
    }

    final jsonAsMap = function.toJson();
    final extra = ++_extraCount;
    jsonAsMap['@extra'] = extra;
    _platform!.send(function: jsonAsMap);

    final stackTrace = StackTrace.current;

    return _rawResultsSubject
        .where((Event event) => event.extra == extra)
        .map(
          (Event event) => _handleTdObject<T>(
            tdObject: event.object,
            function: function,
            stackTrace: stackTrace,
          ),
        )
        .take(1)
        .single;
  }

  @override
  T execute<T extends TdObject>(TdFunction function) {
    assert(_state == _ClientState.initialized);

    if (function is SetTdlibParameters) {
      _claimDatabaseDirectory(function.databaseDirectory);
    }

    final result = _platform!.execute(function: function.toJson());
    final object = result.toTdObject();
    if (object == null) {
      throw client_error.TdError('Object cannot be null');
    }
    return _handleTdObject<T>(
      tdObject: object,
      function: function,
      stackTrace: StackTrace.current,
    );
  }

  @override
  Future<void> initialize({
    Iterable<TdFunction> beforeReceive = const [],
  }) async {
    assert(_state == _ClientState.created);

    final functions = beforeReceive.toList();
    for (final function in functions) {
      if (function is SetTdlibParameters) {
        _claimDatabaseDirectory(function.databaseDirectory);
      }
    }

    // Subscribe before the platform starts: TDLib emits its first updates
    // (authorizationStateWaitTdlibParameters) during the startup drain,
    // and a PublishSubject drops events that have no listener yet.
    _eventsSubscription = _platform!.events.listen((Event event) {
      if (event.extra != null) {
        _rawResultsSubject.add(event);
      } else {
        _updatesSubject.add(event.object);
      }
    });
    try {
      await _platform!.initialize(
        beforeReceive: functions.map((function) => function.toJson()),
      );
    } catch (_) {
      await _eventsSubscription?.cancel();
      _eventsSubscription = null;
      _releaseDatabaseDirectory();
      rethrow;
    }
    _state = _ClientState.initialized;
  }

  @override
  void destroy() {
    assert(_state != _ClientState.destroyed);

    _releaseDatabaseDirectory();
    _eventsSubscription?.cancel();
    _updatesSubject.close();
    _rawResultsSubject.close();
    _platform?.destroy();
    _platform = null;
    _state = _ClientState.destroyed;
  }

  /// Registers this client as the owner of [databaseDirectory], or throws
  /// a [client_error.TdError] when another live client already owns it.
  /// Resending parameters with the directory this client already owns is
  /// a no-op (TDLib allows retrying `setTdlibParameters` after a failure
  /// such as a wrong database encryption key).
  void _claimDatabaseDirectory(String databaseDirectory) {
    final key = normalizeDatabaseDirectory(databaseDirectory);
    if (_databaseDirectory == key) return;

    final owner = _clientsByDatabaseDirectory[key];
    if (owner != null && !identical(owner, this)) {
      throw client_error.TdError(
        'database_directory "$databaseDirectory" is already in use by '
        'another live Client instance in this process. TDLib allows only '
        'one client per database directory (it locks td.binlog in that '
        'directory). Use a distinct directory for a second account, share '
        'the existing client via SharedClientManager, or destroy the '
        'first client first.',
      );
    }

    _releaseDatabaseDirectory();
    _databaseDirectory = key;
    _clientsByDatabaseDirectory[key] = this;
  }

  void _releaseDatabaseDirectory() {
    final key = _databaseDirectory;
    if (key == null) return;
    if (identical(_clientsByDatabaseDirectory[key], this)) {
      _clientsByDatabaseDirectory.remove(key);
    }
    _databaseDirectory = null;
  }

  T _handleTdObject<T extends TdObject>({
    required TdObject tdObject,
    required TdFunction function,
    required StackTrace stackTrace,
  }) {
    if (tdObject is T) {
      return tdObject;
    } else if (tdObject is TdError) {
      Error.throwWithStackTrace(
        TdFunctionException(function: function, error: tdObject),
        stackTrace,
      );
    }
    throw client_error.TdError(
      'Expected type [$T], but was ${tdObject.runtimeType}',
    );
  }
}

enum _ClientState { created, initialized, destroyed }
