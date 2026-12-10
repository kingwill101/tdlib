import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about chats in a community that are joined or owned
/// by a member of the community
@immutable
final class CommunityMemberChats extends TdObject {
  CommunityMemberChats({
    required this.ownedChatIds,
    required this.joinedChatIds,
  });

  /// [ownedChatIds] Identifiers of the chats owned by the member. The chats
  /// will be removed from the community if the member is banned in the
  /// community
  final List<int> ownedChatIds;

  /// [joinedChatIds] Identifiers of the non-owned chats joined by the member
  final List<int> joinedChatIds;

  static const String constructor = 'communityMemberChats';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'owned_chat_ids': ownedChatIds.map((item) => item).toList(),
    'joined_chat_ids': joinedChatIds.map((item) => item).toList(),
    '@type': constructor,
  };

  static CommunityMemberChats? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityMemberChats(
      ownedChatIds: List<int>.from(
        tdListFromJson(
          json['owned_chat_ids'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
      joinedChatIds: List<int>.from(
        tdListFromJson(
          json['joined_chat_ids'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
