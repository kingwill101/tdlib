import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes exchange rate of a currency to USD
@immutable
final class CurrencyExchangeRate extends TdObject {
  CurrencyExchangeRate({required this.currency, required this.rate});

  /// [currency] ISO 4217 currency code of the payment currency
  final String currency;

  /// [rate] Exchange rate of the currency to USD
  final double rate;

  static const String constructor = 'currencyExchangeRate';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'currency': currency,
    'rate': rate,
    '@type': constructor,
  };

  static CurrencyExchangeRate? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CurrencyExchangeRate(
      currency: (json['currency'] as String?) ?? '',
      rate: ((json['rate'] as num?) ?? 0.0).toDouble(),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
