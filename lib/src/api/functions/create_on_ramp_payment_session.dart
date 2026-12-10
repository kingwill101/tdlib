import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Creates a session for an on-ramp payment
/// Returns [OnRampPaymentSession]
@immutable
final class CreateOnRampPaymentSession extends TdFunction {
  CreateOnRampPaymentSession({
    required this.providerId,
    required this.cryptocurrency,
    required this.address,
    required this.paymentMethodName,
    required this.baseCurrency,
    required this.cryptocurrencyAmount,
    required this.baseCurrencyAmount,
    required this.memo,
    required this.theme,
    required this.successReturnUrl,
    required this.failReturnUrl,
  });

  /// [providerId] Unique identifier of the on-ramp provider
  final String providerId;

  /// [cryptocurrency] The cryptocurrency that will be bought
  final String cryptocurrency;

  /// [address] Address to which the cryptocurrency will be sent
  final String address;

  /// [paymentMethodName] Name of the chosen payment method; pass an empty
  /// string if none
  final String paymentMethodName;

  /// [baseCurrency] ISO 4217 currency code of the currency that will be used
  /// for the purchase; pass an empty string if unknown
  final String baseCurrency;

  /// [cryptocurrencyAmount] The amount of the cryptocurrency to buy; pass an
  /// empty string if the user selected base_currency_amount
  final String cryptocurrencyAmount;

  /// [baseCurrencyAmount] The amount of the base currency to spend; pass an
  /// empty string if the user selected cryptocurrency_amount
  final String baseCurrencyAmount;

  /// [memo] Memo for the query; pass an empty string if none
  final String memo;

  /// [theme] Preferred theme for the WebView; pass "light" for a light theme,
  /// "dark" for a dark theme, or leave empty for a default theme
  final String theme;

  /// [successReturnUrl] The URL opened on successful payment; pass an empty
  /// string if none
  final String successReturnUrl;

  /// [failReturnUrl] The URL opened on failed payment; pass an empty string if
  /// none
  final String failReturnUrl;

  static const String constructor = 'createOnRampPaymentSession';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider_id': providerId,
    'cryptocurrency': cryptocurrency,
    'address': address,
    'payment_method_name': paymentMethodName,
    'base_currency': baseCurrency,
    'cryptocurrency_amount': cryptocurrencyAmount,
    'base_currency_amount': baseCurrencyAmount,
    'memo': memo,
    'theme': theme,
    'success_return_url': successReturnUrl,
    'fail_return_url': failReturnUrl,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
