import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains full information about a community
@immutable
final class CommunityFullInfo extends TdObject {
  CommunityFullInfo({
    this.photo,
    required this.chats,
    required this.administratorCount,
    required this.bannedCount,
    required this.addChatRequestCount,
    this.notificationSettings,
  });

  /// [photo] Photo of the community; may be null
  final ChatPhoto? photo;

  /// [chats] Chats belonging to the community
  final List<CommunityChat> chats;

  /// [administratorCount] Number of privileged users in the community; 0 if the
  /// current user isn't an administrator of the community
  final int administratorCount;

  /// [bannedCount] Number of users banned from the community; 0 if the current
  /// user isn't an administrator of the community
  final int bannedCount;

  /// [addChatRequestCount] Number of pending requests for addition of chats to
  /// the community; 0 if the current user isn't an administrator of the
  /// community
  final int addChatRequestCount;

  /// [notificationSettings] Notification settings for the community. Default
  /// notification settings are chosen based on the type of chat in the
  /// community
  final ChatNotificationSettings? notificationSettings;

  static const String constructor = 'communityFullInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'photo': photo?.toJson(),
    'chats': chats.map((item) => item.toJson()).toList(),
    'administrator_count': administratorCount,
    'banned_count': bannedCount,
    'add_chat_request_count': addChatRequestCount,
    'notification_settings': notificationSettings?.toJson(),
    '@type': constructor,
  };

  static CommunityFullInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityFullInfo(
      photo: ChatPhoto.fromJson(tdMapFromJson(json['photo'])),
      chats: List<CommunityChat>.from(
        tdListFromJson(json['chats'])
            .map((item) => CommunityChat.fromJson(tdMapFromJson(item)))
            .whereType<CommunityChat>(),
      ),
      administratorCount: (json['administrator_count'] as int?) ?? 0,
      bannedCount: (json['banned_count'] as int?) ?? 0,
      addChatRequestCount: (json['add_chat_request_count'] as int?) ?? 0,
      notificationSettings: ChatNotificationSettings.fromJson(
        tdMapFromJson(json['notification_settings']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
