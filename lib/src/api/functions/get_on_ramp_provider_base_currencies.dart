import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the list of fiat currencies supported by an on-ramp provider for
/// the given cryptocurrency
/// Returns [Currencies]
@immutable
final class GetOnRampProviderBaseCurrencies extends TdFunction {
  GetOnRampProviderBaseCurrencies({
    required this.providerId,
    required this.cryptocurrency,
  });

  /// [providerId] Unique identifier of the on-ramp provider; only for providers
  /// that support base currencies
  final String providerId;

  /// [cryptocurrency] The cryptocurrency that will be bought
  final String cryptocurrency;

  static const String constructor = 'getOnRampProviderBaseCurrencies';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider_id': providerId,
    'cryptocurrency': cryptocurrency,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
