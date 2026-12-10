import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Accepts or rejects a TON Connect session
/// Returns [Ok]
@immutable
final class SendTonConnectSessionConnectResult extends TdFunction {
  SendTonConnectSessionConnectResult({
    required this.sessionId,
    required this.challengeAnswer,
    required this.isError,
    required this.body,
    required this.traceId,
  });

  /// [sessionId] Unique identifier of the session
  final int sessionId;

  /// [challengeAnswer] Answer to the challenge received from
  /// setTonConnectSessionWalletClientId
  final String challengeAnswer;

  /// [isError] Pass true to reject the request; pass false to accept it
  final bool isError;

  /// [body] Body of the result
  final String body;

  /// [traceId] Identifier to trace the connection request
  final String traceId;

  static const String constructor = 'sendTonConnectSessionConnectResult';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'challenge_answer': challengeAnswer,
    'is_error': isError,
    'body': body,
    'trace_id': traceId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
