import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Edits a welcome message of a chat; requires can_send_welcome_messages
/// administrator right in the chat
/// Returns [Ok]
@immutable
final class EditChatWelcomeMessage extends TdFunction {
  EditChatWelcomeMessage({
    required this.chatId,
    required this.welcomeMessageId,
    this.inputMessageContent,
  });

  /// [chatId] The identifier of the chat
  final int chatId;

  /// [welcomeMessageId] The identifier of the welcome message
  final int welcomeMessageId;

  /// [inputMessageContent] New content of the message. Must be one of the
  /// following types: inputMessageText, inputMessageAnimation,
  /// inputMessageAudio, inputMessageDocument, inputMessagePhoto,
  /// inputMessageRichMessage, inputMessageSticker, inputMessageVideo,
  /// inputMessageVideoNote, or inputMessageVoiceNote
  final InputMessageContent? inputMessageContent;

  static const String constructor = 'editChatWelcomeMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'welcome_message_id': welcomeMessageId,
    'input_message_content': inputMessageContent?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
