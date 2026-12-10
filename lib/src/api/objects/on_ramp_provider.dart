import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes an on-ramp provider
@immutable
final class OnRampProvider extends TdObject {
  OnRampProvider({
    required this.id,
    required this.name,
    required this.cryptocurrencies,
    required this.supportsBaseCurrencies,
    required this.supportsLimits,
    required this.supportsQuote,
  });

  /// [id] Unique identifier of the provider
  final String id;

  /// [name] Name of the provider
  final String name;

  /// [cryptocurrencies] List of cryptocurrencies supported by the provider
  final List<String> cryptocurrencies;

  /// [supportsBaseCurrencies] True, if the provider supports base currencies
  /// and can be used in the method getOnRampProviderBaseCurrencies
  final bool supportsBaseCurrencies;

  /// [supportsLimits] True, if the provider supports limits retrieval using the
  /// method getOnRampPaymentLimits
  final bool supportsLimits;

  /// [supportsQuote] True, if the provider supports quote retrieval using the
  /// method getOnRampPaymentQuote
  final bool supportsQuote;

  static const String constructor = 'onRampProvider';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'cryptocurrencies': cryptocurrencies.map((item) => item).toList(),
    'supports_base_currencies': supportsBaseCurrencies,
    'supports_limits': supportsLimits,
    'supports_quote': supportsQuote,
    '@type': constructor,
  };

  static OnRampProvider? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampProvider(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      cryptocurrencies: List<String>.from(
        tdListFromJson(json['cryptocurrencies'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
      supportsBaseCurrencies:
          (json['supports_base_currencies'] as bool?) ?? false,
      supportsLimits: (json['supports_limits'] as bool?) ?? false,
      supportsQuote: (json['supports_quote'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
