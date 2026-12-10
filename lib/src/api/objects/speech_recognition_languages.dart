import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of probable languages of speech
@immutable
final class SpeechRecognitionLanguages extends TdObject {
  SpeechRecognitionLanguages({required this.languageCodes});

  /// [languageCodes] IETF language tags of the languages in descending order of
  /// their probability; for example, "en-US"
  final List<String> languageCodes;

  static const String constructor = 'speechRecognitionLanguages';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'language_codes': languageCodes.map((item) => item).toList(),
    '@type': constructor,
  };

  static SpeechRecognitionLanguages? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return SpeechRecognitionLanguages(
      languageCodes: List<String>.from(
        tdListFromJson(json['language_codes'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
