import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes settings of a bot. Can be called only if userTypeBot.can_be_edited
/// == true
/// Returns [Ok]
@immutable
final class SetBotSettings extends TdFunction {
  SetBotSettings({required this.botUserId, required this.settings});

  /// [botUserId] Identifier of the target bot
  final int botUserId;

  /// [settings] The new settings of the bot; settings that aren't specified
  /// remain unchanged
  final List<BotSetting> settings;

  static const String constructor = 'setBotSettings';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    'settings': settings.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
