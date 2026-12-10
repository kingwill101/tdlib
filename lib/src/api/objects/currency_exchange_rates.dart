import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of currency exchange rates
@immutable
final class CurrencyExchangeRates extends TdObject {
  CurrencyExchangeRates({required this.rates});

  /// [rates] A list of currency exchange rates
  final List<CurrencyExchangeRate> rates;

  static const String constructor = 'currencyExchangeRates';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'rates': rates.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static CurrencyExchangeRates? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CurrencyExchangeRates(
      rates: List<CurrencyExchangeRate>.from(
        tdListFromJson(json['rates'])
            .map((item) => CurrencyExchangeRate.fromJson(tdMapFromJson(item)))
            .whereType<CurrencyExchangeRate>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
