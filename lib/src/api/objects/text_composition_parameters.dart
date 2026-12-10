import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes parameters of text composition with AI
@immutable
final class TextCompositionParameters extends TdObject {
  TextCompositionParameters({
    required this.translateToLanguageCode,
    required this.styleName,
    required this.addEmojis,
    required this.fixText,
  });

  /// [translateToLanguageCode] Language code to which the text will be
  /// translated; may be empty if none. See translateText.to_language_code for
  /// the list of supported values
  final String translateToLanguageCode;

  /// [styleName] Name of the style of the resulting text; may be empty if none.
  /// Handle updateTextCompositionStyles to get the list of supported styles
  final String styleName;

  /// [addEmojis] True, if emoji will be added to the text
  final bool addEmojis;

  /// [fixText] True, if the text will be fixed in the same way as by
  /// fixTextWithAi
  final bool fixText;

  static const String constructor = 'textCompositionParameters';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'translate_to_language_code': translateToLanguageCode,
    'style_name': styleName,
    'add_emojis': addEmojis,
    'fix_text': fixText,
    '@type': constructor,
  };

  static TextCompositionParameters? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TextCompositionParameters(
      translateToLanguageCode:
          (json['translate_to_language_code'] as String?) ?? '',
      styleName: (json['style_name'] as String?) ?? '',
      addEmojis: (json['add_emojis'] as bool?) ?? false,
      fixText: (json['fix_text'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
