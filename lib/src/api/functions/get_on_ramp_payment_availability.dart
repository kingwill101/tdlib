import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the available on-ramp payment methods based on the current user
/// location
/// Returns [OnRampPaymentAvailability]
@immutable
final class GetOnRampPaymentAvailability extends TdFunction {
  GetOnRampPaymentAvailability({
    required this.providerId,
    required this.cryptocurrency,
    required this.baseCurrency,
  });

  /// [providerId] Unique identifier of the on-ramp provider
  final String providerId;

  /// [cryptocurrency] The cryptocurrency that will be bought
  final String cryptocurrency;

  /// [baseCurrency] ISO 4217 currency code of the currency that will be used
  /// for the purchase; pass an empty string if unknown
  final String baseCurrency;

  static const String constructor = 'getOnRampPaymentAvailability';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider_id': providerId,
    'cryptocurrency': cryptocurrency,
    'base_currency': baseCurrency,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
