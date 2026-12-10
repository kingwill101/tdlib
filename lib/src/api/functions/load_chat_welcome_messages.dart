import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Loads welcome messages of a chat; requires can_send_welcome_messages
/// administrator right in the chat. The loaded messages will be sent through
/// updateChatWelcomeMessages
/// Returns [Ok]
@immutable
final class LoadChatWelcomeMessages extends TdFunction {
  LoadChatWelcomeMessages({required this.chatId});

  /// [chatId] The identifier of the chat
  final int chatId;

  static const String constructor = 'loadChatWelcomeMessages';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
