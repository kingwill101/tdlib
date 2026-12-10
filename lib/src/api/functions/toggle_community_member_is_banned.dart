import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Bans or unbans a member of a community; requires can_ban_members
/// administrator right in the community. A banned member is banned in all
/// chats of the community. Administrators of the community can be banned only
/// by the owner of the community and administrators who can edit
/// administrator rights of the member. If an owner of a chat in the community
/// is banned, then the chat is removed from the community; in this case,
/// can_edit_chat_list administrator right is also required
/// Returns [Ok]
@immutable
final class ToggleCommunityMemberIsBanned extends TdFunction {
  ToggleCommunityMemberIsBanned({
    required this.communityId,
    this.memberId,
    required this.isBanned,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [memberId] Identifier of the member to ban or unban
  final MessageSender? memberId;

  /// [isBanned] Pass true to ban the member; pass false to unban the member
  final bool isBanned;

  static const String constructor = 'toggleCommunityMemberIsBanned';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'member_id': memberId?.toJson(),
    'is_banned': isBanned,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
