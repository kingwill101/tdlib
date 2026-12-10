import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes manually or automatically chosen quote from another message
@immutable
final class TextQuote extends TdObject {
  TextQuote({
    this.text,
    required this.richTexts,
    required this.position,
    required this.isManual,
  });

  /// [text] Text of the quote. Only Bold, Italic, Underline, Strikethrough,
  /// Spoiler, CustomEmoji, and DateTime entities can be present in the text.
  /// May be empty if the quote was chosen from a rich message
  final FormattedText? text;

  /// [richTexts] Rich text of the quote if it was chosen from a rich message;
  /// empty if the quote wasn't chosen from a rich message. Only richTextPlain,
  /// richTextBold, richTextItalic, richTextUnderline, richTextStrikethrough,
  /// richTextSpoiler, richTextSubscript, richTextSuperscript, richTextDateTime,
  /// richTextCustomEmoji, richTextMathematicalExpression, and richTexts can be
  /// present in the texts
  final List<RichText> richTexts;

  /// [position] Approximate quote position in the original message in UTF-16
  /// code units as specified by the message sender. For quotes from rich
  /// messages, it is the position in the text formed by joining plain texts of
  /// all quotable texts of the message, separated by line feeds
  final int position;

  /// [isManual] True, if the quote was manually chosen by the message sender
  final bool isManual;

  static const String constructor = 'textQuote';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text?.toJson(),
    'rich_texts': richTexts.map((item) => item.toJson()).toList(),
    'position': position,
    'is_manual': isManual,
    '@type': constructor,
  };

  static TextQuote? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TextQuote(
      text: FormattedText.fromJson(tdMapFromJson(json['text'])),
      richTexts: List<RichText>.from(
        tdListFromJson(json['rich_texts'])
            .map((item) => RichText.fromJson(tdMapFromJson(item)))
            .whereType<RichText>(),
      ),
      position: (json['position'] as int?) ?? 0,
      isManual: (json['is_manual'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
