import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about a chat invite link
@immutable
final class ChatInviteLinkInfo extends TdObject {
  ChatInviteLinkInfo({
    required this.chatId,
    required this.accessibleFor,
    this.type,
    required this.title,
    this.photo,
    required this.accentColorId,
    required this.description,
    required this.memberCount,
    required this.memberUserIds,
    this.subscriptionInfo,
    required this.createsJoinRequest,
    required this.isPublic,
    this.verificationStatus,
  });

  /// [chatId] Chat identifier of the invite link; 0 if the user has no access
  /// to the chat before joining
  final int chatId;

  /// [accessibleFor] If non-zero, the amount of time for which read access to
  /// the chat will remain available, in seconds
  final int accessibleFor;

  /// [type] Type of the chat
  final InviteLinkChatType? type;

  /// [title] Title of the chat
  final String title;

  /// [photo] Chat photo; may be null
  final ChatPhotoInfo? photo;

  /// [accentColorId] Identifier of the accent color for chat title and
  /// background of chat photo
  final int accentColorId;

  /// param_[description] Chat description
  final String description;

  /// [memberCount] Number of members in the chat
  final int memberCount;

  /// [memberUserIds] User identifiers of some chat members who may be known to
  /// the current user
  final List<int> memberUserIds;

  /// [subscriptionInfo] Information about the subscription plan that must be
  /// paid for by the user to use the link; may be null if the link doesn't
  /// require a subscription
  final ChatInviteLinkSubscriptionInfo? subscriptionInfo;

  /// [createsJoinRequest] True, if the link only creates a join request
  final bool createsJoinRequest;

  /// [isPublic] True, if the chat is a public supergroup or channel, i.e., it
  /// has a username or it is a location-based supergroup
  final bool isPublic;

  /// [verificationStatus] Information about the verification status of the
  /// chat; may be null if none
  final VerificationStatus? verificationStatus;

  static const String constructor = 'chatInviteLinkInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'accessible_for': accessibleFor,
    'type': type?.toJson(),
    'title': title,
    'photo': photo?.toJson(),
    'accent_color_id': accentColorId,
    'description': description,
    'member_count': memberCount,
    'member_user_ids': memberUserIds.map((item) => item).toList(),
    'subscription_info': subscriptionInfo?.toJson(),
    'creates_join_request': createsJoinRequest,
    'is_public': isPublic,
    'verification_status': verificationStatus?.toJson(),
    '@type': constructor,
  };

  static ChatInviteLinkInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatInviteLinkInfo(
      chatId: (json['chat_id'] as int?) ?? 0,
      accessibleFor: (json['accessible_for'] as int?) ?? 0,
      type: InviteLinkChatType.fromJson(tdMapFromJson(json['type'])),
      title: (json['title'] as String?) ?? '',
      photo: ChatPhotoInfo.fromJson(tdMapFromJson(json['photo'])),
      accentColorId: (json['accent_color_id'] as int?) ?? 0,
      description: (json['description'] as String?) ?? '',
      memberCount: (json['member_count'] as int?) ?? 0,
      memberUserIds: List<int>.from(
        tdListFromJson(
          json['member_user_ids'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
      subscriptionInfo: ChatInviteLinkSubscriptionInfo.fromJson(
        tdMapFromJson(json['subscription_info']),
      ),
      createsJoinRequest: (json['creates_join_request'] as bool?) ?? false,
      isPublic: (json['is_public'] as bool?) ?? false,
      verificationStatus: VerificationStatus.fromJson(
        tdMapFromJson(json['verification_status']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
