import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a supergroup or channel with zero or more members (subscribers
/// in the case of channels)
@immutable
final class Supergroup extends TdObject {
  Supergroup({
    required this.id,
    this.usernames,
    required this.date,
    this.status,
    required this.memberCount,
    required this.boostLevel,
    required this.hasAutomaticTranslation,
    required this.hasLinkedChat,
    required this.hasLocation,
    required this.signMessages,
    required this.showMessageSender,
    required this.joinToSendMessages,
    required this.joinByRequest,
    required this.isSlowModeEnabled,
    required this.isChannel,
    required this.isBroadcastGroup,
    required this.isForum,
    required this.isDirectMessagesGroup,
    required this.isAdministeredDirectMessagesGroup,
    this.verificationStatus,
    required this.hasDirectMessagesGroup,
    required this.hasForumTabs,
    required this.hasForumSidebar,
    this.restrictionInfo,
    required this.paidMessageStarCount,
    this.activeStoryState,
  });

  /// [id] Supergroup or channel identifier
  final int id;

  /// [usernames] Usernames of the supergroup or channel; may be null
  final Usernames? usernames;

  /// [date] Point in time (Unix timestamp) when the current user joined, or the
  /// point in time when the supergroup or channel was created, in case the user
  /// is not a member
  final int date;

  /// [status] Status of the current user in the supergroup or channel
  final ChatMemberStatus? status;

  /// [memberCount] Number of members in the supergroup or channel; 0 if
  /// unknown. Currently, it is guaranteed to be known only if the supergroup or
  /// channel was received through getChatSimilarChats, getChatsToPostStories,
  /// getCreatedPublicChats, getGroupsInCommon, getInactiveSupergroupChats,
  /// getRecommendedChats, getSuitableDiscussionChats,
  /// getUserPrivacySettingRules, getVideoChatAvailableParticipants,
  /// searchPublicChats, or in chatFolderInviteLinkInfo.missing_chat_ids, or in
  /// userFullInfo.personal_chat_id, or for chats with messages or stories from
  /// publicForwards and foundStories
  final int memberCount;

  /// [boostLevel] Approximate boost level for the chat
  final int boostLevel;

  /// [hasAutomaticTranslation] True, if automatic translation of messages is
  /// enabled in the channel
  final bool hasAutomaticTranslation;

  /// [hasLinkedChat] True, if the channel has a discussion group, or the
  /// supergroup is the designated discussion group for a channel
  final bool hasLinkedChat;

  /// [hasLocation] True, if the supergroup is connected to a location, i.e.,
  /// the supergroup is a location-based supergroup
  final bool hasLocation;

  /// [signMessages] True, if messages sent to the channel contain the name of
  /// the sender. This field is only applicable to channels
  final bool signMessages;

  /// [showMessageSender] True, if messages sent to the channel have information
  /// about the sender user. This field is only applicable to channels
  final bool showMessageSender;

  /// [joinToSendMessages] True, if users need to join the supergroup before
  /// they can send messages. May be false only for discussion supergroups and
  /// channel direct messages groups
  final bool joinToSendMessages;

  /// [joinByRequest] True, if all users directly joining the supergroup need to
  /// be approved by supergroup administrators
  final bool joinByRequest;

  /// [isSlowModeEnabled] True, if the slow mode is enabled in the supergroup
  final bool isSlowModeEnabled;

  /// [isChannel] True, if the supergroup is a channel, which can have an
  /// unlimited number of subscribers, but only administrators can post there
  /// and see the list of subscribers
  final bool isChannel;

  /// [isBroadcastGroup] True, if the supergroup is a broadcast group, i.e.,
  /// only administrators can send messages and there is no limit on the number
  /// of members
  final bool isBroadcastGroup;

  /// [isForum] True, if the supergroup is a forum with topics
  final bool isForum;

  /// [isDirectMessagesGroup] True, if the supergroup is a direct messages group
  /// for a channel chat
  final bool isDirectMessagesGroup;

  /// [isAdministeredDirectMessagesGroup] True, if the supergroup is a direct
  /// messages group for a channel chat that is administered by the current user
  final bool isAdministeredDirectMessagesGroup;

  /// [verificationStatus] Information about the verification status of the
  /// supergroup or channel; may be null if none
  final VerificationStatus? verificationStatus;

  /// [hasDirectMessagesGroup] True, if the channel has a direct messages group
  final bool hasDirectMessagesGroup;

  /// [hasForumTabs] True, if the supergroup is a forum whose topics are shown
  /// in the same way as in channel direct messages groups
  final bool hasForumTabs;

  /// [hasForumSidebar] True, if the supergroup is a forum whose topics are
  /// shown in a sidebar. If true, then has_forum_tabs is false
  final bool hasForumSidebar;

  /// [restrictionInfo] Information about the restrictions that must be applied
  /// to the corresponding supergroup or channel chat; may be null if none
  final RestrictionInfo? restrictionInfo;

  /// [paidMessageStarCount] Number of Telegram Stars that must be paid by
  /// non-administrator users of the supergroup chat for each sent message
  final int paidMessageStarCount;

  /// [activeStoryState] State of active stories of the supergroup or channel;
  /// may be null if there are no active stories
  final ActiveStoryState? activeStoryState;

  static const String constructor = 'supergroup';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'usernames': usernames?.toJson(),
    'date': date,
    'status': status?.toJson(),
    'member_count': memberCount,
    'boost_level': boostLevel,
    'has_automatic_translation': hasAutomaticTranslation,
    'has_linked_chat': hasLinkedChat,
    'has_location': hasLocation,
    'sign_messages': signMessages,
    'show_message_sender': showMessageSender,
    'join_to_send_messages': joinToSendMessages,
    'join_by_request': joinByRequest,
    'is_slow_mode_enabled': isSlowModeEnabled,
    'is_channel': isChannel,
    'is_broadcast_group': isBroadcastGroup,
    'is_forum': isForum,
    'is_direct_messages_group': isDirectMessagesGroup,
    'is_administered_direct_messages_group': isAdministeredDirectMessagesGroup,
    'verification_status': verificationStatus?.toJson(),
    'has_direct_messages_group': hasDirectMessagesGroup,
    'has_forum_tabs': hasForumTabs,
    'has_forum_sidebar': hasForumSidebar,
    'restriction_info': restrictionInfo?.toJson(),
    'paid_message_star_count': paidMessageStarCount,
    'active_story_state': activeStoryState?.toJson(),
    '@type': constructor,
  };

  static Supergroup? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return Supergroup(
      id: (json['id'] as int?) ?? 0,
      usernames: Usernames.fromJson(tdMapFromJson(json['usernames'])),
      date: (json['date'] as int?) ?? 0,
      status: ChatMemberStatus.fromJson(tdMapFromJson(json['status'])),
      memberCount: (json['member_count'] as int?) ?? 0,
      boostLevel: (json['boost_level'] as int?) ?? 0,
      hasAutomaticTranslation:
          (json['has_automatic_translation'] as bool?) ?? false,
      hasLinkedChat: (json['has_linked_chat'] as bool?) ?? false,
      hasLocation: (json['has_location'] as bool?) ?? false,
      signMessages: (json['sign_messages'] as bool?) ?? false,
      showMessageSender: (json['show_message_sender'] as bool?) ?? false,
      joinToSendMessages: (json['join_to_send_messages'] as bool?) ?? false,
      joinByRequest: (json['join_by_request'] as bool?) ?? false,
      isSlowModeEnabled: (json['is_slow_mode_enabled'] as bool?) ?? false,
      isChannel: (json['is_channel'] as bool?) ?? false,
      isBroadcastGroup: (json['is_broadcast_group'] as bool?) ?? false,
      isForum: (json['is_forum'] as bool?) ?? false,
      isDirectMessagesGroup:
          (json['is_direct_messages_group'] as bool?) ?? false,
      isAdministeredDirectMessagesGroup:
          (json['is_administered_direct_messages_group'] as bool?) ?? false,
      verificationStatus: VerificationStatus.fromJson(
        tdMapFromJson(json['verification_status']),
      ),
      hasDirectMessagesGroup:
          (json['has_direct_messages_group'] as bool?) ?? false,
      hasForumTabs: (json['has_forum_tabs'] as bool?) ?? false,
      hasForumSidebar: (json['has_forum_sidebar'] as bool?) ?? false,
      restrictionInfo: RestrictionInfo.fromJson(
        tdMapFromJson(json['restriction_info']),
      ),
      paidMessageStarCount: (json['paid_message_star_count'] as int?) ?? 0,
      activeStoryState: ActiveStoryState.fromJson(
        tdMapFromJson(json['active_story_state']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
