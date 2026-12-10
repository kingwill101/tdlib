import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes a welcome message of a chat; requires can_send_welcome_messages
/// administrator right in the chat
/// Returns [Ok]
@immutable
final class DeleteChatWelcomeMessage extends TdFunction {
  DeleteChatWelcomeMessage({
    required this.chatId,
    required this.welcomeMessageId,
  });

  /// [chatId] The identifier of the chat
  final int chatId;

  /// [welcomeMessageId] The identifier of the welcome message
  final int welcomeMessageId;

  static const String constructor = 'deleteChatWelcomeMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'welcome_message_id': welcomeMessageId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
