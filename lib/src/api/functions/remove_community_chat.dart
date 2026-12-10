import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Removes a chat from a community. Members of the chat who aren't members of
/// other chats in the community will be removed from the community. Requires
/// owner privileges in the supergroup or channel chat, or ownership of the
/// bot for chats with bots, or can_edit_chat_list administrator right in the
/// community
/// Returns [Ok]
@immutable
final class RemoveCommunityChat extends TdFunction {
  RemoveCommunityChat({required this.communityId, required this.chatId});

  /// [communityId] Identifier of the community
  final int communityId;

  /// [chatId] Identifier of the chat to remove
  final int chatId;

  static const String constructor = 'removeCommunityChat';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'chat_id': chatId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
