import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about notification settings for a chat or a forum
/// topic
@immutable
final class ChatNotificationSettings extends TdObject {
  ChatNotificationSettings({
    required this.useDefaultMuteFor,
    required this.muteFor,
    required this.useDefaultSound,
    required this.soundId,
    required this.useDefaultShowPreview,
    required this.showPreview,
    required this.useDefaultMuteStories,
    required this.muteStories,
    required this.useDefaultStorySound,
    required this.storySoundId,
    required this.useDefaultShowStoryPoster,
    required this.showStoryPoster,
    required this.useDefaultDisablePinnedMessageNotifications,
    required this.disablePinnedMessageNotifications,
    required this.useDefaultDisableMentionNotifications,
    required this.disableMentionNotifications,
  });

  /// [useDefaultMuteFor] If true, the value for the topic's chat, the chat's
  /// community, or the relevant type of chat is used instead of mute_for
  final bool useDefaultMuteFor;

  /// [muteFor] Time left before notifications will be unmuted, in seconds
  final int muteFor;

  /// [useDefaultSound] If true, the value for the topic's chat, the chat's
  /// community, or the relevant type of chat is used instead of sound_id
  final bool useDefaultSound;

  /// [soundId] Identifier of the notification sound to be played for messages;
  /// 0 if sound is disabled
  final int soundId;

  /// [useDefaultShowPreview] If true, the value for the topic's chat, the
  /// chat's community, or the relevant type of chat is used instead of
  /// show_preview
  final bool useDefaultShowPreview;

  /// [showPreview] True, if message content must be displayed in notifications
  final bool showPreview;

  /// [useDefaultMuteStories] If true, the value for the chat's community or the
  /// relevant type of chat is used instead of mute_stories
  final bool useDefaultMuteStories;

  /// [muteStories] True, if story notifications are disabled for the chat
  final bool muteStories;

  /// [useDefaultStorySound] If true, the value for the chat's community or the
  /// relevant type of chat is used instead of story_sound_id
  final bool useDefaultStorySound;

  /// [storySoundId] Identifier of the notification sound to be played for
  /// stories; 0 if sound is disabled
  final int storySoundId;

  /// [useDefaultShowStoryPoster] If true, the value for the chat's community or
  /// the relevant type of chat is used instead of show_story_poster
  final bool useDefaultShowStoryPoster;

  /// [showStoryPoster] True, if the chat that posted a story must be displayed
  /// in notifications
  final bool showStoryPoster;

  /// [useDefaultDisablePinnedMessageNotifications] If true, the value for the
  /// topic's chat, the chat's community, or the relevant type of chat is used
  /// instead of disable_pinned_message_notifications
  final bool useDefaultDisablePinnedMessageNotifications;

  /// [disablePinnedMessageNotifications] If true, notifications for incoming
  /// pinned messages will be created as for an ordinary unread message
  final bool disablePinnedMessageNotifications;

  /// [useDefaultDisableMentionNotifications] If true, the value for the topic's
  /// chat, the chat's community, or the relevant type of chat is used instead
  /// of disable_mention_notifications
  final bool useDefaultDisableMentionNotifications;

  /// [disableMentionNotifications] If true, notifications for messages with
  /// mentions will be created as for an ordinary unread message
  final bool disableMentionNotifications;

  static const String constructor = 'chatNotificationSettings';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'use_default_mute_for': useDefaultMuteFor,
    'mute_for': muteFor,
    'use_default_sound': useDefaultSound,
    'sound_id': soundId.toString(),
    'use_default_show_preview': useDefaultShowPreview,
    'show_preview': showPreview,
    'use_default_mute_stories': useDefaultMuteStories,
    'mute_stories': muteStories,
    'use_default_story_sound': useDefaultStorySound,
    'story_sound_id': storySoundId.toString(),
    'use_default_show_story_poster': useDefaultShowStoryPoster,
    'show_story_poster': showStoryPoster,
    'use_default_disable_pinned_message_notifications':
        useDefaultDisablePinnedMessageNotifications,
    'disable_pinned_message_notifications': disablePinnedMessageNotifications,
    'use_default_disable_mention_notifications':
        useDefaultDisableMentionNotifications,
    'disable_mention_notifications': disableMentionNotifications,
    '@type': constructor,
  };

  static ChatNotificationSettings? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatNotificationSettings(
      useDefaultMuteFor: (json['use_default_mute_for'] as bool?) ?? false,
      muteFor: (json['mute_for'] as int?) ?? 0,
      useDefaultSound: (json['use_default_sound'] as bool?) ?? false,
      soundId:
          int.tryParse((json['sound_id'] as dynamic)?.toString() ?? '') ?? 0,
      useDefaultShowPreview:
          (json['use_default_show_preview'] as bool?) ?? false,
      showPreview: (json['show_preview'] as bool?) ?? false,
      useDefaultMuteStories:
          (json['use_default_mute_stories'] as bool?) ?? false,
      muteStories: (json['mute_stories'] as bool?) ?? false,
      useDefaultStorySound: (json['use_default_story_sound'] as bool?) ?? false,
      storySoundId:
          int.tryParse((json['story_sound_id'] as dynamic)?.toString() ?? '') ??
          0,
      useDefaultShowStoryPoster:
          (json['use_default_show_story_poster'] as bool?) ?? false,
      showStoryPoster: (json['show_story_poster'] as bool?) ?? false,
      useDefaultDisablePinnedMessageNotifications:
          (json['use_default_disable_pinned_message_notifications'] as bool?) ??
          false,
      disablePinnedMessageNotifications:
          (json['disable_pinned_message_notifications'] as bool?) ?? false,
      useDefaultDisableMentionNotifications:
          (json['use_default_disable_mention_notifications'] as bool?) ?? false,
      disableMentionNotifications:
          (json['disable_mention_notifications'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
