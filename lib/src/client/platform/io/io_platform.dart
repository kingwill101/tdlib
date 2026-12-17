import 'dart:async';
import 'dart:convert';
import 'dart:ffi' as ffi;

import 'package:rxdart/rxdart.dart';
import 'package:tdlib2/td_api.dart';

import '../../td_error.dart' as client_error;
import '../platform.dart';
import 'drain_budget.dart';
import 'json_bindings.dart';
import 'orphan_client_tracker.dart';

/// Single-isolate TDLib JSON client using **non-blocking** receive.
///
/// ```
/// UI / main isolate
/// ─────────────────
/// send / execute  →  libtdjson (same thread)
/// Timer poll      →  td_json_client_receive(client, 0)  // never blocks
/// updates stream  ←  drained events
/// ```
///
/// `td_json_client_receive` with timeout `0` returns immediately when the
/// queue is empty, so no background isolate is required. TDLib still runs its
/// own internal threads for network/DB work. What stays on this isolate is
/// request serialization, response JSON parsing, and update dispatch, so
/// drain passes are time-boxed (see `drain_budget.dart` in this directory)
/// to keep update storms from starving frames on a Flutter UI isolate.
///
/// Lifecycle is in-memory only: create → use → [destroy]. After a Flutter
/// hot restart, fully restart the app process.
final class PlatformImpl implements Platform {
  ffi.Pointer? _client;
  Timer? _pollTimer;
  bool _draining = false;
  bool _drainQueued = false;
  bool _alive = false;
  final PublishSubject<Event> _eventsSubject = PublishSubject<Event>();

  /// How often to poll an empty receive queue.
  static const Duration _pollInterval = Duration(milliseconds: 16);

  @override
  Future<void> initialize({
    Iterable<Map<String, dynamic>> beforeReceive = const [],
  }) async {
    if (_client != null) {
      throw client_error.TdError('Client already initiated!');
    }

    final bindings = JsonBindings();
    // Flutter hot restart discards this Dart object but not the native TDLib
    // client. Release its database lock before making a replacement client.
    OrphanClientTracker.instance.initialize(bindings.destroy);
    _client = bindings.createClient();
    OrphanClientTracker.instance.add(_client!);
    _alive = true;

    for (final function in beforeReceive) {
      final result = bindings.execute(_client!, json.encode(function));
      if (result['@type'] == 'error') {
        throw client_error.TdError(result.toString());
      }
    }

    // Start non-blocking poll. First drain immediately so early auth updates
    // are not delayed by one poll interval.
    _drainReceive();
    _pollTimer = Timer.periodic(_pollInterval, (_) => _drainReceive());
  }

  /// Pull ready events with timeout 0 (non-blocking), time-boxed so one
  /// pass never monopolizes this isolate. Parsing an event can itself
  /// take arbitrarily long for a huge payload; the budget bounds how many
  /// such parses one pass performs (at least one).
  void _drainReceive() {
    final client = _client;
    if (!_alive || client == null || _eventsSubject.isClosed || _draining) {
      return;
    }

    _draining = true;
    try {
      final bindings = JsonBindings();
      final stopwatch = Stopwatch()..start();
      var processed = 0;
      var backlog = false;
      while (_alive) {
        final raw = bindings.receive(client, 0);
        if (raw == null) break;

        processed++;
        _dispatchRaw(raw);

        if (shouldStopDraining(
          processed: processed,
          elapsed: stopwatch.elapsed,
        )) {
          // There may be more queued; the next pass finds out with an
          // empty receive if there is not.
          backlog = true;
          break;
        }
      }

      // Backlog remains — reschedule on the *event* queue (Timer), never
      // via chained microtasks. Microtasks run before the next frame
      // callback, so a continuous microtask drain blocks painting and
      // causes ANRs. The short delay additionally guarantees frame slots
      // between passes under a sustained storm.
      if (backlog && _alive && !_eventsSubject.isClosed) {
        _queueDrain(drainBacklogDelay);
      }
    } finally {
      _draining = false;
    }
  }

  /// Schedules a drain pass, coalescing duplicate requests (many sends in
  /// one turn would otherwise queue many empty passes).
  void _queueDrain([Duration delay = Duration.zero]) {
    if (_drainQueued || !_alive) return;
    _drainQueued = true;
    Timer(delay, () {
      _drainQueued = false;
      _drainReceive();
    });
  }

  void _dispatchRaw(String raw) {
    late final Map<String, dynamic> newJson;
    try {
      newJson = json.decode(raw) as Map<String, dynamic>;
    } catch (e) {
      // ignore: avoid_print
      print('[tdlib] JSON decode failed: $e raw=$raw');
      return;
    }

    TdObject? object;
    try {
      object = newJson.toTdObject();
    } catch (e) {
      // ignore: avoid_print
      print('[tdlib] Deserialization failed for @type=${newJson['@type']}: $e');
      return;
    }
    if (object == null) return;

    if (_eventsSubject.isClosed) return;
    _eventsSubject.add(Event(object: object, extra: newJson['@extra'] as int?));
  }

  @override
  Stream<Event> get events => _eventsSubject;

  @override
  Map<String, dynamic> execute({required Map<String, dynamic> function}) {
    final client = _client;
    if (client == null) {
      throw client_error.TdError('Client not initiated!');
    }
    return JsonBindings().execute(client, json.encode(function));
  }

  @override
  void send({required Map<String, dynamic> function}) {
    final client = _client;
    if (client == null) {
      throw client_error.TdError('Client not initiated!');
    }
    JsonBindings().send(client, json.encode(function));
    // Responses may already be queued; drain on the event queue so we do not
    // starve frames under load (see _drainReceive backlog note).
    _queueDrain();
  }

  @override
  void destroy() {
    _alive = false;
    _pollTimer?.cancel();
    _pollTimer = null;
    if (!_eventsSubject.isClosed) {
      _eventsSubject.close();
    }
    if (_client != null) {
      final client = _client!;
      OrphanClientTracker.instance.remove(client);
      JsonBindings().destroy(client);
      _client = null;
    }
  }
}
