import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes manually chosen quote from another message
@immutable
final class InputTextQuote extends TdObject {
  InputTextQuote({this.text, required this.richTexts, required this.position});

  /// [text] Text of the quote; 0-getOption("message_reply_quote_length_max")
  /// characters. Only Bold, Italic, Underline, Strikethrough, Spoiler,
  /// CustomEmoji, and DateTime entities are allowed to be kept and must be kept
  /// in the quote. Ignored if rich_texts are non-empty
  final FormattedText? text;

  /// [richTexts] Quote from a rich message; pass an empty array if the quote
  /// isn't chosen from a rich message. Must contain one element for each quoted
  /// text of the message in the order of their appearance. The first and the
  /// last elements can contain only a part of the corresponding text; all other
  /// elements must contain the whole text. Formatting of the quoted parts must
  /// be kept. Mathematical expressions must be quoted entirely. Buttons in
  /// pageBlockButtonRow, anchors and dividers can't be quoted. There can be up
  /// to 32 quoted texts with total length up to
  /// getOption("message_reply_quote_length_max") characters
  final List<RichText> richTexts;

  /// [position] Quote position in the original message in UTF-16 code units.
  /// For quotes from rich messages, it is the position in the text formed by
  /// joining plain texts of all quotable texts of the message, separated by
  /// line feeds
  final int position;

  static const String constructor = 'inputTextQuote';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text?.toJson(),
    'rich_texts': richTexts.map((item) => item.toJson()).toList(),
    'position': position,
    '@type': constructor,
  };

  static InputTextQuote? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return InputTextQuote(
      text: FormattedText.fromJson(tdMapFromJson(json['text'])),
      richTexts: List<RichText>.from(
        tdListFromJson(json['rich_texts'])
            .map((item) => RichText.fromJson(tdMapFromJson(item)))
            .whereType<RichText>(),
      ),
      position: (json['position'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
