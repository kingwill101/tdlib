import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Informs TDLib that an audio file was listened to by the user
/// Returns [Ok]
@immutable
final class ListenToAudio extends TdFunction {
  ListenToAudio({required this.audioFileId, required this.duration});

  /// [audioFileId] Identifier of the file with the audio
  final int audioFileId;

  /// [duration] Duration of listening to the audio, in seconds
  final int duration;

  static const String constructor = 'listenToAudio';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'audio_file_id': audioFileId,
    'duration': duration,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
