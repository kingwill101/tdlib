import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Closes a TON Connect session
/// Returns [Ok]
@immutable
final class DisconnectTonConnectSession extends TdFunction {
  DisconnectTonConnectSession({required this.sessionId, required this.body});

  /// [sessionId] Unique identifier of the TON Connect session to close
  final int sessionId;

  /// [body] Encrypted body of the disconnect event; may be empty if the session
  /// has already been closed. Use getTonConnectSessionNextEventId to get the
  /// event identifier for the event
  final String body;

  static const String constructor = 'disconnectTonConnectSession';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'body': body,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
