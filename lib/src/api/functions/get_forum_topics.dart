import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns found forum topics in a forum supergroup chat or a chat with a bot
/// with topics. This is a temporary method for getting information about the
/// topic list from the server
/// Returns [ForumTopics]
@immutable
final class GetForumTopics extends TdFunction {
  GetForumTopics({
    required this.chatId,
    required this.query,
    required this.iconCustomEmojiId,
    required this.excludeOpen,
    required this.excludeClosed,
    required this.offsetDate,
    required this.offsetMessageId,
    required this.offsetForumTopicId,
    required this.limit,
  });

  /// [chatId] Identifier of the chat
  final int chatId;

  /// [query] Query to search for in the forum topic's name
  final String query;

  /// [iconCustomEmojiId] If non-zero, then only topics with the icon with the
  /// given custom emoji identifier will be returned; must be 0 in chats with
  /// bots
  final int iconCustomEmojiId;

  /// [excludeOpen] Pass true to exclude open topics; must be false in chats
  /// with bots
  final bool excludeOpen;

  /// [excludeClosed] Pass true to exclude closed topics; must be false in chats
  /// with bots
  final bool excludeClosed;

  /// [offsetDate] The date starting from which the results need to be fetched.
  /// Use 0 or any date in the future to get results from the last topic
  final int offsetDate;

  /// [offsetMessageId] The message identifier of the last message in the last
  /// found topic, or 0 for the first request
  final int offsetMessageId;

  /// [offsetForumTopicId] The forum topic identifier of the last found topic,
  /// or 0 for the first request
  final int offsetForumTopicId;

  /// [limit] The maximum number of forum topics to be returned; up to 100. For
  /// optimal performance, the number of returned forum topics is chosen by
  /// TDLib and can be smaller than the specified limit
  final int limit;

  static const String constructor = 'getForumTopics';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'query': query,
    'icon_custom_emoji_id': iconCustomEmojiId,
    'exclude_open': excludeOpen,
    'exclude_closed': excludeClosed,
    'offset_date': offsetDate,
    'offset_message_id': offsetMessageId,
    'offset_forum_topic_id': offsetForumTopicId,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
