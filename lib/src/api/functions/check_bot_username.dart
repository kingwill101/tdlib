import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Checks whether a username can be set for a new bot or assigned as a
/// secondary username to an existing bot. Use checkChatUsername to check a
/// username for other chat types
/// Returns [CheckChatUsernameResult]
@immutable
final class CheckBotUsername extends TdFunction {
  CheckBotUsername({required this.username, required this.isSecondary});

  /// [username] Username to be checked
  final String username;

  /// [isSecondary] Pass true to check whether the username is suitable as a
  /// secondary username for an existing bot; pass false to check whether the
  /// username is suitable for createBot
  final bool isSecondary;

  static const String constructor = 'checkBotUsername';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'username': username,
    'is_secondary': isSecondary,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
