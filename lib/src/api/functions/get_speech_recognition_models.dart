import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the newest models for on-device speech recognition supported by
/// the given version of the speech recognition library, including models for
/// speech language and voice activity detection. If the request fails or no
/// models are returned, then built-in models or recognizeSpeech must be used
/// instead. The method is supposed to be called after an application update,
/// before the first on-device speech recognition, and from application
/// settings
/// Returns [SpeechRecognitionModels]
@immutable
final class GetSpeechRecognitionModels extends TdFunction {
  GetSpeechRecognitionModels({required this.version});

  /// [version] Version of the speech recognition library built into the
  /// application; must be positive
  final int version;

  static const String constructor = 'getSpeechRecognitionModels';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'version': version,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
