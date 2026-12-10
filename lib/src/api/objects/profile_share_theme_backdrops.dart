import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of backdrops that can be used as a background of a theme
/// of the screen for sharing a link to a user or a chat
@immutable
final class ProfileShareThemeBackdrops extends TdObject {
  ProfileShareThemeBackdrops({required this.backdrops});

  /// [backdrops] The list of backdrops
  final List<ProfileShareThemeBackdrop> backdrops;

  static const String constructor = 'profileShareThemeBackdrops';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'backdrops': backdrops.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static ProfileShareThemeBackdrops? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ProfileShareThemeBackdrops(
      backdrops: List<ProfileShareThemeBackdrop>.from(
        tdListFromJson(json['backdrops'])
            .map(
              (item) => ProfileShareThemeBackdrop.fromJson(tdMapFromJson(item)),
            )
            .whereType<ProfileShareThemeBackdrop>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
