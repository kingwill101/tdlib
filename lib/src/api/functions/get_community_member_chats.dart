import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns chats in a community that were joined by a member of the
/// community; requires can_ban_members administrator right in the community.
/// Can be used to show chats that will be affected by the member ban
/// Returns [CommunityMemberChats]
@immutable
final class GetCommunityMemberChats extends TdFunction {
  GetCommunityMemberChats({required this.communityId, this.memberId});

  /// [communityId] Identifier of the community
  final int communityId;

  /// [memberId] Identifier of the member
  final MessageSender? memberId;

  static const String constructor = 'getCommunityMemberChats';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'member_id': memberId?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
