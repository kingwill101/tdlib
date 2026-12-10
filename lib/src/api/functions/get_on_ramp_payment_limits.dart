import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the limits for an on-ramp payment; only for providers that support
/// limits retrieval
/// Returns [OnRampPaymentLimits]
@immutable
final class GetOnRampPaymentLimits extends TdFunction {
  GetOnRampPaymentLimits({
    required this.providerId,
    required this.cryptocurrency,
    required this.baseCurrency,
    required this.paymentMethodName,
  });

  /// [providerId] Unique identifier of the on-ramp provider
  final String providerId;

  /// [cryptocurrency] The cryptocurrency that will be bought
  final String cryptocurrency;

  /// [baseCurrency] ISO 4217 currency code of the currency that will be used
  /// for the purchase
  final String baseCurrency;

  /// [paymentMethodName] Name of the chosen payment method; pass an empty
  /// string if none
  final String paymentMethodName;

  static const String constructor = 'getOnRampPaymentLimits';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider_id': providerId,
    'cryptocurrency': cryptocurrency,
    'base_currency': baseCurrency,
    'payment_method_name': paymentMethodName,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
