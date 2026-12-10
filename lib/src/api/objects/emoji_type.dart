import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes an emoji
@immutable
sealed class EmojiType extends TdObject {
  const EmojiType();

  static const String constructor = 'emojiType';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [EmojiTypeCustomEmoji]
  /// [EmojiTypeRegular]
  static EmojiType? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case EmojiTypeCustomEmoji.constructor:
        return EmojiTypeCustomEmoji.fromJson(json);

      case EmojiTypeRegular.constructor:
        return EmojiTypeRegular.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A custom emoji
@immutable
final class EmojiTypeCustomEmoji extends EmojiType {
  EmojiTypeCustomEmoji({required this.customEmojiId});

  /// [customEmojiId] Identifier of the custom emoji
  final int customEmojiId;

  static const String constructor = 'emojiTypeCustomEmoji';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'custom_emoji_id': customEmojiId.toString(),
    '@type': constructor,
  };

  static EmojiTypeCustomEmoji? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return EmojiTypeCustomEmoji(
      customEmojiId:
          int.tryParse(
            (json['custom_emoji_id'] as dynamic)?.toString() ?? '',
          ) ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A regular emoji
@immutable
final class EmojiTypeRegular extends EmojiType {
  EmojiTypeRegular({required this.emoji});

  /// [emoji] Text representation of the emoji
  final String emoji;

  static const String constructor = 'emojiTypeRegular';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'emoji': emoji,
    '@type': constructor,
  };

  static EmojiTypeRegular? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return EmojiTypeRegular(emoji: (json['emoji'] as String?) ?? '');
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
