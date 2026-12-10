import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Adds a chat to a community. If the current user isn't allowed to change
/// the list of chats in the community, then a request to add the chat is sent
/// to administrators of the community instead and the method fails with the
/// error "COMMUNITY_REQUEST_CREATED"
/// Returns [Ok]
@immutable
final class AddCommunityChat extends TdFunction {
  AddCommunityChat({
    required this.communityId,
    required this.chatId,
    required this.isHidden,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [chatId] Identifier of the chat to add; only chats with owned bots and
  /// owned basic group, supergroup, and channel chats are allowed; basic group
  /// chats will be automatically upgraded to supergroup chats. A community can
  /// have up to getOption("community_chat_count_max") supergroup and channel
  /// chats and up to getOption("community_bot_count_max") chats with bots;
  /// otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH"
  final int chatId;

  /// [isHidden] Pass true if the chat will be visible only to administrators of
  /// the community
  final bool isHidden;

  static const String constructor = 'addCommunityChat';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'chat_id': chatId,
    'is_hidden': isHidden,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
