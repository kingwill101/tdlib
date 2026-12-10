import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a quote for an on-ramp payment; only for providers that support
/// quote retrieval
/// Returns [OnRampPaymentQuote]
@immutable
final class GetOnRampPaymentQuote extends TdFunction {
  GetOnRampPaymentQuote({
    required this.providerId,
    required this.cryptocurrency,
    required this.baseCurrency,
    required this.cryptocurrencyAmount,
    required this.baseCurrencyAmount,
    required this.paymentMethodName,
  });

  /// [providerId] Unique identifier of the on-ramp provider
  final String providerId;

  /// [cryptocurrency] The cryptocurrency that will be bought
  final String cryptocurrency;

  /// [baseCurrency] ISO 4217 currency code of the currency that will be used
  /// for the purchase
  final String baseCurrency;

  /// [cryptocurrencyAmount] The amount of the cryptocurrency to buy; pass an
  /// empty string if the user selected base_currency_amount
  final String cryptocurrencyAmount;

  /// [baseCurrencyAmount] The amount of the base currency to spend; pass an
  /// empty string if the user selected cryptocurrency_amount
  final String baseCurrencyAmount;

  /// [paymentMethodName] Name of the chosen payment method; pass an empty
  /// string if none
  final String paymentMethodName;

  static const String constructor = 'getOnRampPaymentQuote';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider_id': providerId,
    'cryptocurrency': cryptocurrency,
    'base_currency': baseCurrency,
    'cryptocurrency_amount': cryptocurrencyAmount,
    'base_currency_amount': baseCurrencyAmount,
    'payment_method_name': paymentMethodName,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
