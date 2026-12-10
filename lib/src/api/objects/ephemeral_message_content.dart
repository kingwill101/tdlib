import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes ephemeral content of a regular message, which must be shown
/// instead of the regular content
@immutable
final class EphemeralMessageContent extends TdObject {
  EphemeralMessageContent({
    required this.canBeSaved,
    required this.hasTimestampedMedia,
    this.content,
    this.replyMarkup,
  });

  /// [canBeSaved] True, if the content of the message can be saved locally
  final bool canBeSaved;

  /// [hasTimestampedMedia] True, if media timestamp entities refer to media in
  /// this message as opposed to media in the replied-to message
  final bool hasTimestampedMedia;

  /// [content] Content of the message
  final MessageContent? content;

  /// [replyMarkup] Reply markup for the message; may be null if none
  final ReplyMarkup? replyMarkup;

  static const String constructor = 'ephemeralMessageContent';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_be_saved': canBeSaved,
    'has_timestamped_media': hasTimestampedMedia,
    'content': content?.toJson(),
    'reply_markup': replyMarkup?.toJson(),
    '@type': constructor,
  };

  static EphemeralMessageContent? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return EphemeralMessageContent(
      canBeSaved: (json['can_be_saved'] as bool?) ?? false,
      hasTimestampedMedia: (json['has_timestamped_media'] as bool?) ?? false,
      content: MessageContent.fromJson(tdMapFromJson(json['content'])),
      replyMarkup: ReplyMarkup.fromJson(tdMapFromJson(json['reply_markup'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
