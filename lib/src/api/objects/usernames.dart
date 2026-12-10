import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes usernames assigned to a user, a supergroup, or a channel
@immutable
final class Usernames extends TdObject {
  Usernames({
    required this.activeUsernames,
    required this.disabledUsernames,
    required this.editableUsername,
    required this.collectibleUsernames,
    required this.secondaryUsername,
  });

  /// [activeUsernames] List of active usernames; the first one must be shown as
  /// the primary username. The order of active usernames can be changed with
  /// reorderActiveUsernames, reorderBotActiveUsernames, or
  /// reorderSupergroupActiveUsernames
  final List<String> activeUsernames;

  /// [disabledUsernames] List of currently disabled usernames; the username can
  /// be activated with toggleUsernameIsActive, toggleBotUsernameIsActive, or
  /// toggleSupergroupUsernameIsActive
  final List<String> disabledUsernames;

  /// [editableUsername] Active or disabled username, which may be changed with
  /// setUsername or setSupergroupUsername
  final String editableUsername;

  /// [collectibleUsernames] Collectible usernames that were purchased at
  /// https://fragment.com and can be passed to getCollectibleItemInfo for more
  /// details
  final List<String> collectibleUsernames;

  /// [secondaryUsername] Secondary non-collectible username. Currently, must be
  /// non-empty only for bot accounts. Can't be used in
  /// toggleBotUsernameIsActive; use addBotSecondaryUsername or
  /// deleteBotSecondaryUsername to edit it. If the username is disabled, then a
  /// Telegram Premium subscription is required to re-enable it
  final String secondaryUsername;

  static const String constructor = 'usernames';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'active_usernames': activeUsernames.map((item) => item).toList(),
    'disabled_usernames': disabledUsernames.map((item) => item).toList(),
    'editable_username': editableUsername,
    'collectible_usernames': collectibleUsernames.map((item) => item).toList(),
    'secondary_username': secondaryUsername,
    '@type': constructor,
  };

  static Usernames? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return Usernames(
      activeUsernames: List<String>.from(
        tdListFromJson(json['active_usernames'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
      disabledUsernames: List<String>.from(
        tdListFromJson(json['disabled_usernames'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
      editableUsername: (json['editable_username'] as String?) ?? '',
      collectibleUsernames: List<String>.from(
        tdListFromJson(json['collectible_usernames'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
      secondaryUsername: (json['secondary_username'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
