import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns available on-ramp providers
/// Returns [OnRampProviders]
@immutable
final class GetOnRampProviders extends TdFunction {
  GetOnRampProviders({required this.cryptocurrency});

  /// [cryptocurrency] Pass a cryptocurrency to receive only providers that
  /// support it; pass an empty string to receive all providers
  final String cryptocurrency;

  static const String constructor = 'getOnRampProviders';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'cryptocurrency': cryptocurrency,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
