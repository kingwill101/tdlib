import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the theme of the screen for sharing a link to the current user or
/// a chat. The chat must have a username. Requires can_change_info
/// administrator right in supergroups and channels
/// Returns [Ok]
@immutable
final class SetProfileShareTheme extends TdFunction {
  SetProfileShareTheme({required this.chatId, this.theme});

  /// [chatId] Identifier of the chat with the current user, or an identifier of
  /// a supergroup or a channel chat
  final int chatId;

  /// [theme] The new theme; pass null to use the default theme
  final InputProfileShareTheme? theme;

  static const String constructor = 'setProfileShareTheme';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'theme': theme?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
