import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Removes a background from the list of installed backgrounds
/// Returns [Ok]
@immutable
final class RemoveInstalledBackground extends TdFunction {
  RemoveInstalledBackground({required this.backgroundId});

  /// [backgroundId] The background identifier
  final int backgroundId;

  static const String constructor = 'removeInstalledBackground';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'background_id': backgroundId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
