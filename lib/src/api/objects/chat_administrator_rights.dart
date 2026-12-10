import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes rights of the administrator
@immutable
final class ChatAdministratorRights extends TdObject {
  ChatAdministratorRights({
    required this.canManageChat,
    required this.canChangeInfo,
    required this.canPostMessages,
    required this.canEditMessages,
    required this.canDeleteMessages,
    required this.canInviteUsers,
    required this.canRestrictMembers,
    required this.canPinMessages,
    required this.canManageTopics,
    required this.canPromoteMembers,
    required this.canManageVideoChats,
    required this.canPostStories,
    required this.canEditStories,
    required this.canDeleteStories,
    required this.canManageDirectMessages,
    required this.canManageTags,
    required this.canSendWelcomeMessages,
    required this.isAnonymous,
  });

  /// [canManageChat] True, if the administrator can access the chat event log,
  /// get the boost list, see hidden supergroup and channel members, report
  /// supergroup spam messages, ignore slow mode, and send messages to the chat
  /// without paying Telegram Stars. Implied by any other privilege; applicable
  /// to supergroups and channels only
  final bool canManageChat;

  /// [canChangeInfo] True, if the administrator can change the chat title,
  /// photo, and other settings
  final bool canChangeInfo;

  /// [canPostMessages] True, if the administrator can create channel posts,
  /// approve suggested channel posts, or view channel statistics; applicable to
  /// channels only
  final bool canPostMessages;

  /// [canEditMessages] True, if the administrator can edit messages of other
  /// users and pin messages; applicable to channels only
  final bool canEditMessages;

  /// [canDeleteMessages] True, if the administrator can delete messages of
  /// other users
  final bool canDeleteMessages;

  /// [canInviteUsers] True, if the administrator can invite new users to the
  /// chat
  final bool canInviteUsers;

  /// [canRestrictMembers] True, if the administrator can restrict, ban, or
  /// unban chat members or view supergroup statistics
  final bool canRestrictMembers;

  /// [canPinMessages] True, if the administrator can pin messages; applicable
  /// to basic groups and supergroups only
  final bool canPinMessages;

  /// [canManageTopics] True, if the administrator can create, rename, close,
  /// reopen, hide, and unhide forum topics; applicable to forum supergroups
  /// only
  final bool canManageTopics;

  /// [canPromoteMembers] True, if the administrator can add new administrators
  /// with a subset of their own privileges or demote administrators who were
  /// directly or indirectly promoted by them; applicable to supergroups and
  /// channels only
  final bool canPromoteMembers;

  /// [canManageVideoChats] True, if the administrator can manage video chats
  final bool canManageVideoChats;

  /// [canPostStories] True, if the administrator can create new chat stories,
  /// or edit and delete posted stories; applicable to supergroups and channels
  /// only
  final bool canPostStories;

  /// [canEditStories] True, if the administrator can edit stories posted by
  /// other users, post stories to the chat page, pin chat stories, and access
  /// the story archive; applicable to supergroups and channels only
  final bool canEditStories;

  /// [canDeleteStories] True, if the administrator can delete stories posted by
  /// other users; applicable to supergroups and channels only
  final bool canDeleteStories;

  /// [canManageDirectMessages] True, if the administrator can answer channel
  /// direct messages; applicable to channels only
  final bool canManageDirectMessages;

  /// [canManageTags] True, if the administrator can change tags of other users;
  /// applicable to basic groups and supergroups only
  final bool canManageTags;

  /// [canSendWelcomeMessages] True, if the administrator can manage and send
  /// welcome messages
  final bool canSendWelcomeMessages;

  /// [isAnonymous] True, if the administrator isn't shown in the chat member
  /// list and sends messages anonymously; applicable to supergroups only
  final bool isAnonymous;

  static const String constructor = 'chatAdministratorRights';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_manage_chat': canManageChat,
    'can_change_info': canChangeInfo,
    'can_post_messages': canPostMessages,
    'can_edit_messages': canEditMessages,
    'can_delete_messages': canDeleteMessages,
    'can_invite_users': canInviteUsers,
    'can_restrict_members': canRestrictMembers,
    'can_pin_messages': canPinMessages,
    'can_manage_topics': canManageTopics,
    'can_promote_members': canPromoteMembers,
    'can_manage_video_chats': canManageVideoChats,
    'can_post_stories': canPostStories,
    'can_edit_stories': canEditStories,
    'can_delete_stories': canDeleteStories,
    'can_manage_direct_messages': canManageDirectMessages,
    'can_manage_tags': canManageTags,
    'can_send_welcome_messages': canSendWelcomeMessages,
    'is_anonymous': isAnonymous,
    '@type': constructor,
  };

  static ChatAdministratorRights? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatAdministratorRights(
      canManageChat: (json['can_manage_chat'] as bool?) ?? false,
      canChangeInfo: (json['can_change_info'] as bool?) ?? false,
      canPostMessages: (json['can_post_messages'] as bool?) ?? false,
      canEditMessages: (json['can_edit_messages'] as bool?) ?? false,
      canDeleteMessages: (json['can_delete_messages'] as bool?) ?? false,
      canInviteUsers: (json['can_invite_users'] as bool?) ?? false,
      canRestrictMembers: (json['can_restrict_members'] as bool?) ?? false,
      canPinMessages: (json['can_pin_messages'] as bool?) ?? false,
      canManageTopics: (json['can_manage_topics'] as bool?) ?? false,
      canPromoteMembers: (json['can_promote_members'] as bool?) ?? false,
      canManageVideoChats: (json['can_manage_video_chats'] as bool?) ?? false,
      canPostStories: (json['can_post_stories'] as bool?) ?? false,
      canEditStories: (json['can_edit_stories'] as bool?) ?? false,
      canDeleteStories: (json['can_delete_stories'] as bool?) ?? false,
      canManageDirectMessages:
          (json['can_manage_direct_messages'] as bool?) ?? false,
      canManageTags: (json['can_manage_tags'] as bool?) ?? false,
      canSendWelcomeMessages:
          (json['can_send_welcome_messages'] as bool?) ?? false,
      isAnonymous: (json['is_anonymous'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
