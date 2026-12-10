import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a pending TON Connect request
@immutable
final class TonConnectRequest extends TdObject {
  TonConnectRequest({
    required this.sessionId,
    required this.messageId,
    required this.body,
    required this.expirationDate,
    required this.topic,
    required this.traceId,
  });

  /// [sessionId] Unique identifier of the session
  final int sessionId;

  /// [messageId] Unique identifier of the service message in the chat 777000
  /// with the request
  final int messageId;

  /// [body] Body of the request
  final String body;

  /// [expirationDate] Point in time (Unix timestamp) when the request will
  /// expire; 0 if never
  final int expirationDate;

  /// [topic] Topic of the request; may be empty if none
  final String topic;

  /// [traceId] Identifier to trace the request; may be empty if none
  final String traceId;

  static const String constructor = 'tonConnectRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId.toString(),
    'message_id': messageId,
    'body': body,
    'expiration_date': expirationDate,
    'topic': topic,
    'trace_id': traceId,
    '@type': constructor,
  };

  static TonConnectRequest? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectRequest(
      sessionId:
          int.tryParse((json['session_id'] as dynamic)?.toString() ?? '') ?? 0,
      messageId: (json['message_id'] as int?) ?? 0,
      body: (json['body'] as String?) ?? '',
      expirationDate: (json['expiration_date'] as int?) ?? 0,
      topic: (json['topic'] as String?) ?? '',
      traceId: (json['trace_id'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
