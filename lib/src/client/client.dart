import 'client_impl.dart';

import '../../td_api.dart';
import 'platform/web/web_platform.dart'
    if (dart.library.ffi) 'platform/io/io_platform.dart';

abstract interface class Client {
  factory Client.create() => ClientImpl(platform: PlatformImpl());

  Stream<TdObject> get updates;

  Future<void> initialize({Iterable<TdFunction> beforeReceive = const []});

  /// Sends [function] asynchronously; the returned future completes with
  /// the response when TDLib produces it. TDLib does its network and
  /// database work on its own native threads, so awaiting this does not
  /// block the calling isolate. Prefer this over [execute] for every
  /// function that is not documented as synchronously callable.
  Future<T> send<T extends TdObject>(TdFunction function);

  /// Executes [function] synchronously on the calling isolate and blocks
  /// it until TDLib answers. Only functions documented in the TDLib
  /// schema as "can be called synchronously" (typically small pure
  /// helpers such as `setLogVerbosityLevel`) may be used here; anything
  /// else fails or risks stalling the UI isolate. Use [send] otherwise.
  T execute<T extends TdObject>(TdFunction function);

  void destroy();
}
