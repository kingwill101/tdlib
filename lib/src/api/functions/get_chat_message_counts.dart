import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns approximate numbers of messages of the specified types in the chat
/// or its topic
/// Returns [ChatMessageCounts]
@immutable
final class GetChatMessageCounts extends TdFunction {
  GetChatMessageCounts({
    required this.chatId,
    this.topicId,
    required this.filters,
    required this.returnLocal,
  });

  /// [chatId] Identifier of the chat in which to count messages
  final int chatId;

  /// [topicId] Pass a topic identifier to get the numbers of messages only in a
  /// specific topic; pass null to get the numbers of messages in all topics;
  /// message threads aren't supported
  final MessageTopic? topicId;

  /// [filters] Filters for message content; searchMessagesFilterEmpty is
  /// unsupported in this function
  final List<SearchMessagesFilter> filters;

  /// [returnLocal] Pass true to get the numbers of messages without sending
  /// network requests; -1 is returned for the numbers of messages, which are
  /// unknown locally
  final bool returnLocal;

  static const String constructor = 'getChatMessageCounts';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'topic_id': topicId?.toJson(),
    'filters': filters.map((item) => item.toJson()).toList(),
    'return_local': returnLocal,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
