import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a backdrop that can be used as a background of a theme of the
/// screen for sharing a link to a user or a chat
@immutable
final class ProfileShareThemeBackdrop extends TdObject {
  ProfileShareThemeBackdrop({
    required this.id,
    required this.name,
    this.colors,
  });

  /// [id] Unique identifier of the backdrop
  final int id;

  /// [name] Name of the backdrop
  final String name;

  /// [colors] Colors of the backdrop
  final UpgradedGiftBackdropColors? colors;

  static const String constructor = 'profileShareThemeBackdrop';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'colors': colors?.toJson(),
    '@type': constructor,
  };

  static ProfileShareThemeBackdrop? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ProfileShareThemeBackdrop(
      id: (json['id'] as int?) ?? 0,
      name: (json['name'] as String?) ?? '',
      colors: UpgradedGiftBackdropColors.fromJson(
        tdMapFromJson(json['colors']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
