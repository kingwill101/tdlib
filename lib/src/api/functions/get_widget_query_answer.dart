import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends a widget query to a bot and returns an answer. Returns an error with
/// code 502 if the bot fails to answer the query before the query timeout
/// expires
/// Returns [WidgetQueryAnswer]
@immutable
final class GetWidgetQueryAnswer extends TdFunction {
  GetWidgetQueryAnswer({
    required this.chatId,
    required this.messageId,
    this.queryType,
    required this.data,
  });

  /// [chatId] Identifier of the chat with the message
  final int chatId;

  /// [messageId] Identifier of the widget message from which the query
  /// originated. The message must not be scheduled
  final int messageId;

  /// [queryType] Type of the query
  final WidgetQueryType? queryType;

  /// [data] Data of the query
  final String data;

  static const String constructor = 'getWidgetQueryAnswer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'message_id': messageId,
    'query_type': queryType?.toJson(),
    'data': data,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
