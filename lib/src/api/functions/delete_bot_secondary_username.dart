import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Removes a secondary username from a bot. Can be called only if
/// userTypeBot.can_be_edited == true and the bot has a secondary username
/// Returns [Ok]
@immutable
final class DeleteBotSecondaryUsername extends TdFunction {
  DeleteBotSecondaryUsername({required this.botUserId});

  /// [botUserId] Identifier of the target bot
  final int botUserId;

  static const String constructor = 'deleteBotSecondaryUsername';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
