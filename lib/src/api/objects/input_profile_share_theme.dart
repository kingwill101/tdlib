import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a theme of the screen for sharing a link to a user or a chat to
/// be set
@immutable
sealed class InputProfileShareTheme extends TdObject {
  const InputProfileShareTheme();

  static const String constructor = 'inputProfileShareTheme';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [InputProfileShareThemeEmoji]
  /// [InputProfileShareThemeUpgradedGift]
  static InputProfileShareTheme? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case InputProfileShareThemeEmoji.constructor:
        return InputProfileShareThemeEmoji.fromJson(json);

      case InputProfileShareThemeUpgradedGift.constructor:
        return InputProfileShareThemeUpgradedGift.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A theme with emoji placed on a background
@immutable
final class InputProfileShareThemeEmoji extends InputProfileShareTheme {
  InputProfileShareThemeEmoji({
    required this.emojis,
    required this.useDefaultBackground,
    required this.backgroundBackdropId,
  });

  /// [emojis] The emoji; 0-6 regular or custom emoji. If empty, then
  /// use_default_background must be false
  final List<EmojiType> emojis;

  /// [useDefaultBackground] Pass true to use the default background; otherwise,
  /// the backdrop with identifier background_backdrop_id will be used as
  /// background
  final bool useDefaultBackground;

  /// [backgroundBackdropId] Identifier of the backdrop to be used as
  /// background; ignored if use_default_background is true. Use
  /// getProfileShareThemeBackdrops to get the list of available backdrops
  final int backgroundBackdropId;

  static const String constructor = 'inputProfileShareThemeEmoji';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'emojis': emojis.map((item) => item.toJson()).toList(),
    'use_default_background': useDefaultBackground,
    'background_backdrop_id': backgroundBackdropId,
    '@type': constructor,
  };

  static InputProfileShareThemeEmoji? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return InputProfileShareThemeEmoji(
      emojis: List<EmojiType>.from(
        tdListFromJson(json['emojis'])
            .map((item) => EmojiType.fromJson(tdMapFromJson(item)))
            .whereType<EmojiType>(),
      ),
      useDefaultBackground: (json['use_default_background'] as bool?) ?? false,
      backgroundBackdropId: (json['background_backdrop_id'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A theme based on an upgraded gift
@immutable
final class InputProfileShareThemeUpgradedGift extends InputProfileShareTheme {
  InputProfileShareThemeUpgradedGift({required this.receivedGiftId});

  /// [receivedGiftId] Identifier of the upgraded gift, which is owned by the
  /// user or the chat, for which the theme is set
  final String receivedGiftId;

  static const String constructor = 'inputProfileShareThemeUpgradedGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'received_gift_id': receivedGiftId,
    '@type': constructor,
  };

  static InputProfileShareThemeUpgradedGift? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return InputProfileShareThemeUpgradedGift(
      receivedGiftId: (json['received_gift_id'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
