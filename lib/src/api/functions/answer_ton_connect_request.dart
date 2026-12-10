import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends an answer for a request received through TON Connect
/// Returns [Ok]
@immutable
final class AnswerTonConnectRequest extends TdFunction {
  AnswerTonConnectRequest({
    required this.sessionId,
    required this.messageId,
    required this.traceId,
    required this.body,
  });

  /// [sessionId] Unique identifier of the TON Connect session
  final int sessionId;

  /// [messageId] Identifier of the message with the request
  final int messageId;

  /// [traceId] Identifier to trace the request
  final String traceId;

  /// [body] Body of the response
  final String body;

  static const String constructor = 'answerTonConnectRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'message_id': messageId,
    'trace_id': traceId,
    'body': body,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
