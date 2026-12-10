import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Adds a bot to or removes it from the attachment and side menus. The bot
/// can be added to the menus only if
/// userTypeBot.can_be_added_to_attachment_menu == true
/// Returns [Ok]
@immutable
final class ToggleBotIsAddedToAttachmentMenu extends TdFunction {
  ToggleBotIsAddedToAttachmentMenu({
    required this.botUserId,
    required this.isAdded,
    required this.allowWriteAccess,
  });

  /// [botUserId] Bot's user identifier
  final int botUserId;

  /// [isAdded] Pass true to add the bot to the attachment menu; pass false to
  /// remove the bot from the attachment menu
  final bool isAdded;

  /// [allowWriteAccess] Pass true if the current user allowed the bot to send
  /// them messages. Ignored if is_added is false
  final bool allowWriteAccess;

  static const String constructor = 'toggleBotIsAddedToAttachmentMenu';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    'is_added': isAdded,
    'allow_write_access': allowWriteAccess,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
