import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Recognizes speech in an audio file and returns the recognized text; can be
/// used only if getOption("can_recognize_speech") or speech recognition trial
/// is available; must not be used in secret chats. The file must be in OGG
/// format with the Opus codec and must have a size of up to 1 MB
/// Returns [Text]
@immutable
final class RecognizeSpeechInFile extends TdFunction {
  RecognizeSpeechInFile({this.audioFile, required this.recognitionId});

  /// [audioFile] The audio file
  final InputFile? audioFile;

  /// [recognitionId] Unique identifier of the speech recognition, which will be
  /// used in updateSpeechRecognitionInFile to send partially recognized text;
  /// pass 0 if partial results aren't needed
  final int recognitionId;

  static const String constructor = 'recognizeSpeechInFile';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'audio_file': audioFile?.toJson(),
    'recognition_id': recognitionId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
