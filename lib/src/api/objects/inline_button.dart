import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a button inside a rich message
@immutable
final class InlineButton extends TdObject {
  InlineButton({this.text, this.style, this.type});

  /// [text] Text of the button; only richTexts, richTextPlain, and
  /// richTextCustomEmoji are allowed
  final RichText? text;

  /// [style] Style of the button
  final ButtonStyle? style;

  /// [type] Type of the button; must be one of inlineKeyboardButtonTypeUrl,
  /// inlineKeyboardButtonTypeLoginUrl, inlineKeyboardButtonTypeWebApp,
  /// inlineKeyboardButtonTypeCallback, inlineKeyboardButtonTypeSwitchInline,
  /// inlineKeyboardButtonTypeUser, or inlineKeyboardButtonTypeCopyText.
  /// Additionally, inlineKeyboardButtonTypeCallbackWithPassword and
  /// inlineKeyboardButtonTypeDisabled may be received in incoming messages.
  /// Regular users may use only inlineKeyboardButtonTypeUrl,
  /// inlineKeyboardButtonTypeUser and inlineKeyboardButtonTypeCopyText
  final InlineKeyboardButtonType? type;

  static const String constructor = 'inlineButton';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text?.toJson(),
    'style': style?.toJson(),
    'type': type?.toJson(),
    '@type': constructor,
  };

  static InlineButton? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return InlineButton(
      text: RichText.fromJson(tdMapFromJson(json['text'])),
      style: ButtonStyle.fromJson(tdMapFromJson(json['style'])),
      type: InlineKeyboardButtonType.fromJson(tdMapFromJson(json['type'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
