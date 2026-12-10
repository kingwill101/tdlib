import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of currencies
@immutable
final class Currencies extends TdObject {
  Currencies({required this.currencies});

  /// [currencies] A list of ISO 4217 currency codes
  final List<String> currencies;

  static const String constructor = 'currencies';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'currencies': currencies.map((item) => item).toList(),
    '@type': constructor,
  };

  static Currencies? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return Currencies(
      currencies: List<String>.from(
        tdListFromJson(json['currencies'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
