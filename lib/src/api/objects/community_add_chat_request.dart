import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a request to add a chat to a community
@immutable
final class CommunityAddChatRequest extends TdObject {
  CommunityAddChatRequest({
    required this.chatId,
    required this.isHidden,
    required this.senderUserId,
    required this.date,
  });

  /// [chatId] Identifier of the chat to be added
  final int chatId;

  /// [isHidden] True, if the chat will be visible only to administrators of the
  /// community
  final bool isHidden;

  /// [senderUserId] Identifier of the user who sent the request
  final int senderUserId;

  /// [date] Point in time (Unix timestamp) when the request was sent
  final int date;

  static const String constructor = 'communityAddChatRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'is_hidden': isHidden,
    'sender_user_id': senderUserId,
    'date': date,
    '@type': constructor,
  };

  static CommunityAddChatRequest? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityAddChatRequest(
      chatId: (json['chat_id'] as int?) ?? 0,
      isHidden: (json['is_hidden'] as bool?) ?? false,
      senderUserId: (json['sender_user_id'] as int?) ?? 0,
      date: (json['date'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
