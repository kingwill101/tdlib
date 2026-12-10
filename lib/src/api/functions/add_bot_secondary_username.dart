import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Adds a secondary username to a bot. Can be called only if
/// userTypeBot.can_be_edited, the bot has no secondary username, and the
/// current user has a Telegram Premium subscription. May return an error with
/// a message "OWNER_USERNAMES_LIMIT_EXCEEDED" if the current user already
/// owns at least getOption("secondary_bot_username_count_max") bots with a
/// secondary username
/// Returns [Ok]
@immutable
final class AddBotSecondaryUsername extends TdFunction {
  AddBotSecondaryUsername({required this.botUserId, required this.username});

  /// [botUserId] Identifier of the target bot
  final int botUserId;

  /// [username] The new secondary username; must be non-empty. Use
  /// checkBotUsername to check username validity
  final String username;

  static const String constructor = 'addBotSecondaryUsername';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    'username': username,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
