import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns information about the next messages of the specified type in the
/// chat split by days. Returns the results in reverse chronological order.
/// Can return a partial result for the last returned day. The behavior of
/// this method depends on the value of the option "utc_time_offset"
/// Returns [MessageCalendar]
@immutable
final class GetChatMessageCalendar extends TdFunction {
  GetChatMessageCalendar({
    required this.chatId,
    this.topicId,
    this.filter,
    required this.fromMessageId,
  });

  /// [chatId] Identifier of the chat in which to return information about
  /// messages
  final int chatId;

  /// [topicId] Pass a topic identifier to get the result only in a specific
  /// topic; pass null to get the result in all topics; forum topics and message
  /// threads aren't supported
  final MessageTopic? topicId;

  /// [filter] Filter for message content. Filters searchMessagesFilterEmpty,
  /// searchMessagesFilterMention, searchMessagesFilterUnreadMention,
  /// searchMessagesFilterUnreadReaction, and searchMessagesFilterUnreadPollVote
  /// are unsupported in this function
  final SearchMessagesFilter? filter;

  /// [fromMessageId] The message identifier from which to return information
  /// about messages; use 0 to get results from the last message
  final int fromMessageId;

  static const String constructor = 'getChatMessageCalendar';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'topic_id': topicId?.toJson(),
    'filter': filter?.toJson(),
    'from_message_id': fromMessageId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
