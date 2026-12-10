import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the music attached to a story. Can be called only if
/// story.can_be_edited == true and the story isn't being edited now
/// Returns [Ok]
@immutable
final class EditStoryMusic extends TdFunction {
  EditStoryMusic({
    required this.storyPosterChatId,
    required this.storyId,
    this.music,
  });

  /// [storyPosterChatId] Identifier of the chat that posted the story
  final int storyPosterChatId;

  /// [storyId] Identifier of the story to edit
  final int storyId;

  /// [music] The new music; pass null to remove music from the story. The music
  /// can be up to 60 seconds long
  final InputAudio? music;

  static const String constructor = 'editStoryMusic';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'story_poster_chat_id': storyPosterChatId,
    'story_id': storyId,
    'music': music?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
