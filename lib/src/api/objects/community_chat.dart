import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a chat in a community
@immutable
final class CommunityChat extends TdObject {
  CommunityChat({
    required this.chatId,
    required this.canViewHistory,
    required this.isHidden,
  });

  /// [chatId] Identifier of the chat in the community
  final int chatId;

  /// [canViewHistory] True, if the message history of the chat can be viewed
  final bool canViewHistory;

  /// [isHidden] True, if the chat is hidden in the list of community chats; for
  /// community administrators only
  final bool isHidden;

  static const String constructor = 'communityChat';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'can_view_history': canViewHistory,
    'is_hidden': isHidden,
    '@type': constructor,
  };

  static CommunityChat? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityChat(
      chatId: (json['chat_id'] as int?) ?? 0,
      canViewHistory: (json['can_view_history'] as bool?) ?? false,
      isHidden: (json['is_hidden'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
