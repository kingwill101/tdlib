import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns exchange rates of currencies to USD
/// Returns [CurrencyExchangeRates]
@immutable
final class GetCurrencyExchangeRates extends TdFunction {
  const GetCurrencyExchangeRates();

  static const String constructor = 'getCurrencyExchangeRates';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
