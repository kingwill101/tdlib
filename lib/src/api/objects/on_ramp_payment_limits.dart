import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes limits for an on-ramp purchase
@immutable
final class OnRampPaymentLimits extends TdObject {
  OnRampPaymentLimits({
    required this.paymentMethod,
    required this.baseCurrencyMinAmount,
    required this.baseCurrencyMaxAmount,
    required this.cryptocurrencyMinAmount,
    required this.cryptocurrencyMaxAmount,
  });

  /// [paymentMethod] The payment method to be used
  final String paymentMethod;

  /// [baseCurrencyMinAmount] The minimum allowed amount of the base currency
  final String baseCurrencyMinAmount;

  /// [baseCurrencyMaxAmount] The maximum allowed amount of the base currency
  final String baseCurrencyMaxAmount;

  /// [cryptocurrencyMinAmount] The minimum allowed amount of the bought
  /// cryptocurrency
  final String cryptocurrencyMinAmount;

  /// [cryptocurrencyMaxAmount] The maximum allowed amount of the bought
  /// cryptocurrency
  final String cryptocurrencyMaxAmount;

  static const String constructor = 'onRampPaymentLimits';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'payment_method': paymentMethod,
    'base_currency_min_amount': baseCurrencyMinAmount,
    'base_currency_max_amount': baseCurrencyMaxAmount,
    'cryptocurrency_min_amount': cryptocurrencyMinAmount,
    'cryptocurrency_max_amount': cryptocurrencyMaxAmount,
    '@type': constructor,
  };

  static OnRampPaymentLimits? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampPaymentLimits(
      paymentMethod: (json['payment_method'] as String?) ?? '',
      baseCurrencyMinAmount:
          (json['base_currency_min_amount'] as String?) ?? '',
      baseCurrencyMaxAmount:
          (json['base_currency_max_amount'] as String?) ?? '',
      cryptocurrencyMinAmount:
          (json['cryptocurrency_min_amount'] as String?) ?? '',
      cryptocurrencyMaxAmount:
          (json['cryptocurrency_max_amount'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
