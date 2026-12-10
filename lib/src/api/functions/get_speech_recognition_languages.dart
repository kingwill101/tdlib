import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the 1-3 most probable languages of speech in voice notes
/// Returns [SpeechRecognitionLanguages]
@immutable
final class GetSpeechRecognitionLanguages extends TdFunction {
  GetSpeechRecognitionLanguages({required this.chatId});

  /// [chatId] Identifier of the chat; pass 0 if none
  final int chatId;

  static const String constructor = 'getSpeechRecognitionLanguages';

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
