import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a theme of the screen for sharing a link to a user or a chat
@immutable
sealed class ProfileShareTheme extends TdObject {
  const ProfileShareTheme();

  static const String constructor = 'profileShareTheme';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [ProfileShareThemeEmoji]
  /// [ProfileShareThemeUpgradedGift]
  static ProfileShareTheme? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case ProfileShareThemeEmoji.constructor:
        return ProfileShareThemeEmoji.fromJson(json);

      case ProfileShareThemeUpgradedGift.constructor:
        return ProfileShareThemeUpgradedGift.fromJson(json);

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
final class ProfileShareThemeEmoji extends ProfileShareTheme {
  ProfileShareThemeEmoji({
    required this.emojis,
    required this.useDefaultBackground,
    required this.backgroundBackdropId,
  });

  /// [emojis] The emoji; 0-6 regular or custom emoji. If empty, then
  /// use_default_background is false
  final List<EmojiType> emojis;

  /// [useDefaultBackground] True, if the default background is used; otherwise,
  /// the backdrop with identifier background_backdrop_id is used as background
  final bool useDefaultBackground;

  /// [backgroundBackdropId] Identifier of the backdrop used as background; must
  /// be ignored if use_default_background is true. Use
  /// getProfileShareThemeBackdrops to get details about the backdrop
  final int backgroundBackdropId;

  static const String constructor = 'profileShareThemeEmoji';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'emojis': emojis.map((item) => item.toJson()).toList(),
    'use_default_background': useDefaultBackground,
    'background_backdrop_id': backgroundBackdropId,
    '@type': constructor,
  };

  static ProfileShareThemeEmoji? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ProfileShareThemeEmoji(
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

/// A theme based on an upgraded gift owned by the user or the chat
@immutable
final class ProfileShareThemeUpgradedGift extends ProfileShareTheme {
  ProfileShareThemeUpgradedGift({this.gift});

  /// [gift] The upgraded gift
  final UpgradedGift? gift;

  static const String constructor = 'profileShareThemeUpgradedGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift': gift?.toJson(),
    '@type': constructor,
  };

  static ProfileShareThemeUpgradedGift? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ProfileShareThemeUpgradedGift(
      gift: UpgradedGift.fromJson(tdMapFromJson(json['gift'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
