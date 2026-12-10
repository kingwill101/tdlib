import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a quote for an on-ramp purchase
@immutable
final class OnRampPaymentQuote extends TdObject {
  OnRampPaymentQuote({
    required this.paymentMethod,
    required this.expirationDate,
    required this.baseCurrencyAmount,
    required this.cryptocurrencyAmount,
    required this.cryptocurrencyPrice,
    required this.feeAmount,
    required this.extraFeeAmount,
    required this.networkFeeAmount,
    required this.totalAmount,
  });

  /// [paymentMethod] The payment method to be used
  final String paymentMethod;

  /// [expirationDate] Point in time (Unix timestamp) when the quote will expire
  final int expirationDate;

  /// [baseCurrencyAmount] Paid amount of the base currency
  final String baseCurrencyAmount;

  /// [cryptocurrencyAmount] Purchased amount of the cryptocurrency
  final String cryptocurrencyAmount;

  /// [cryptocurrencyPrice] The price of the cryptocurrency
  final String cryptocurrencyPrice;

  /// [feeAmount] Fee amount
  final String feeAmount;

  /// [extraFeeAmount] Extra fee amount
  final String extraFeeAmount;

  /// [networkFeeAmount] Network fee amount
  final String networkFeeAmount;

  /// [totalAmount] Total paid amount
  final String totalAmount;

  static const String constructor = 'onRampPaymentQuote';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'payment_method': paymentMethod,
    'expiration_date': expirationDate,
    'base_currency_amount': baseCurrencyAmount,
    'cryptocurrency_amount': cryptocurrencyAmount,
    'cryptocurrency_price': cryptocurrencyPrice,
    'fee_amount': feeAmount,
    'extra_fee_amount': extraFeeAmount,
    'network_fee_amount': networkFeeAmount,
    'total_amount': totalAmount,
    '@type': constructor,
  };

  static OnRampPaymentQuote? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampPaymentQuote(
      paymentMethod: (json['payment_method'] as String?) ?? '',
      expirationDate: (json['expiration_date'] as int?) ?? 0,
      baseCurrencyAmount: (json['base_currency_amount'] as String?) ?? '',
      cryptocurrencyAmount: (json['cryptocurrency_amount'] as String?) ?? '',
      cryptocurrencyPrice: (json['cryptocurrency_price'] as String?) ?? '',
      feeAmount: (json['fee_amount'] as String?) ?? '',
      extraFeeAmount: (json['extra_fee_amount'] as String?) ?? '',
      networkFeeAmount: (json['network_fee_amount'] as String?) ?? '',
      totalAmount: (json['total_amount'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
