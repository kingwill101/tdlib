import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains models for on-device speech recognition
@immutable
final class SpeechRecognitionModels extends TdObject {
  SpeechRecognitionModels({
    required this.models,
    this.languageDetectionModel,
    this.voiceActivityDetectionModel,
  });

  /// [models] The list of models for speech recognition
  final List<SpeechRecognitionModel> models;

  /// [languageDetectionModel] The file with the model for speech language
  /// detection; may be null if none
  final Document? languageDetectionModel;

  /// [voiceActivityDetectionModel] The file with the model for voice activity
  /// detection; may be null if none
  final Document? voiceActivityDetectionModel;

  static const String constructor = 'speechRecognitionModels';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'models': models.map((item) => item.toJson()).toList(),
    'language_detection_model': languageDetectionModel?.toJson(),
    'voice_activity_detection_model': voiceActivityDetectionModel?.toJson(),
    '@type': constructor,
  };

  static SpeechRecognitionModels? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return SpeechRecognitionModels(
      models: List<SpeechRecognitionModel>.from(
        tdListFromJson(json['models'])
            .map((item) => SpeechRecognitionModel.fromJson(tdMapFromJson(item)))
            .whereType<SpeechRecognitionModel>(),
      ),
      languageDetectionModel: Document.fromJson(
        tdMapFromJson(json['language_detection_model']),
      ),
      voiceActivityDetectionModel: Document.fromJson(
        tdMapFromJson(json['voice_activity_detection_model']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
