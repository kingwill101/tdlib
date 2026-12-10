import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the list of backdrops that can be used as a background of a theme
/// of the screen for sharing a link to a user or a chat
/// Returns [ProfileShareThemeBackdrops]
@immutable
final class GetProfileShareThemeBackdrops extends TdFunction {
  const GetProfileShareThemeBackdrops();

  static const String constructor = 'getProfileShareThemeBackdrops';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
