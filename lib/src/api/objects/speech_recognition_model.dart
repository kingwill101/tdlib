import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a model for on-device speech recognition
@immutable
final class SpeechRecognitionModel extends TdObject {
  SpeechRecognitionModel({
    this.document,
    required this.languageCodes,
    required this.version,
  });

  /// [document] The file with the model
  final Document? document;

  /// [languageCodes] IETF language tags of the languages supported by the model
  final List<String> languageCodes;

  /// [version] The minimum version of the speech recognition library that
  /// supports the model
  final int version;

  static const String constructor = 'speechRecognitionModel';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'document': document?.toJson(),
    'language_codes': languageCodes.map((item) => item).toList(),
    'version': version,
    '@type': constructor,
  };

  static SpeechRecognitionModel? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return SpeechRecognitionModel(
      document: Document.fromJson(tdMapFromJson(json['document'])),
      languageCodes: List<String>.from(
        tdListFromJson(json['language_codes'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
      version: (json['version'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
