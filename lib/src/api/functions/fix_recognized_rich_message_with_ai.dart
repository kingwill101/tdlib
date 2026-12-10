import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Fixes a rich message with text received as a result of speech recognition
/// using an AI model by correcting recognition errors and adding punctuation.
/// May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram
/// Premium is required to send further requests
/// Returns [RichMessage]
@immutable
final class FixRecognizedRichMessageWithAi extends TdFunction {
  FixRecognizedRichMessageWithAi({this.message});

  /// [message] The message with the recognized text
  final InputRichMessage? message;

  static const String constructor = 'fixRecognizedRichMessageWithAi';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'message': message?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
