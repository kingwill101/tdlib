import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Replies to a callback query with an ephemeral message; for bots only.
/// Returns the sent message
/// Returns [Message]
@immutable
final class ReplyToCallbackQueryWithEphemeralMessage extends TdFunction {
  ReplyToCallbackQueryWithEphemeralMessage({
    required this.callbackQueryId,
    required this.replaceCallbackQueryMessage,
    required this.protectContent,
    this.replyMarkup,
    this.inputMessageContent,
  });

  /// [callbackQueryId] Identifier of the callback query
  final int callbackQueryId;

  /// [replaceCallbackQueryMessage] Pass true if the ephemeral message must
  /// replace the message from which the callback query originated
  final bool replaceCallbackQueryMessage;

  /// [protectContent] Pass true if the content of the message must be protected
  /// from forwarding and saving
  final bool protectContent;

  /// [replyMarkup] The new message reply markup; pass null if none
  final ReplyMarkup? replyMarkup;

  /// [inputMessageContent] New content of the message. Must be one of the
  /// following types: inputMessageText, inputMessageAnimation,
  /// inputMessageAudio, inputMessageDocument, inputMessagePhoto,
  /// inputMessageRichMessage, inputMessageSticker, inputMessageVideo,
  /// inputMessageVideoNote, inputMessageVoiceNote, inputMessageLocation,
  /// inputMessageVenue, or inputMessageContact
  final InputMessageContent? inputMessageContent;

  static const String constructor = 'replyToCallbackQueryWithEphemeralMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'callback_query_id': callbackQueryId,
    'replace_callback_query_message': replaceCallbackQueryMessage,
    'protect_content': protectContent,
    'reply_markup': replyMarkup?.toJson(),
    'input_message_content': inputMessageContent?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
