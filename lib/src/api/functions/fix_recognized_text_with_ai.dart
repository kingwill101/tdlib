import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Fixes text received as a result of speech recognition using an AI model by
/// correcting recognition errors and adding punctuation; must not be used in
/// secret chats. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM"
/// if Telegram Premium is required to send further requests
/// Returns [FormattedText]
@immutable
final class FixRecognizedTextWithAi extends TdFunction {
  FixRecognizedTextWithAi({this.text});

  /// [text] The recognized text
  final FormattedText? text;

  static const String constructor = 'fixRecognizedTextWithAi';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
