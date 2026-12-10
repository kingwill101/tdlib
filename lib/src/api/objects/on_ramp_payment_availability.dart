import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes availability of cryptocurrency purchase through an on-ramp
/// provider
@immutable
final class OnRampPaymentAvailability extends TdObject {
  OnRampPaymentAvailability({
    required this.isAllowed,
    required this.isPurchaseAllowed,
    required this.methods,
    required this.countryCode,
    required this.state,
  });

  /// [isAllowed] True, if the current user can use the provider
  final bool isAllowed;

  /// [isPurchaseAllowed] True, if the current user can purchase through the
  /// provider
  final bool isPurchaseAllowed;

  /// [methods] The list of available payment methods
  final List<OnRampPaymentMethod> methods;

  /// [countryCode] A two-letter ISO 3166-1 alpha-2 country code of the current
  /// user's country
  final String countryCode;

  /// [state] Code of the state of the current user; may be empty if unknown
  final String state;

  static const String constructor = 'onRampPaymentAvailability';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'is_allowed': isAllowed,
    'is_purchase_allowed': isPurchaseAllowed,
    'methods': methods.map((item) => item.toJson()).toList(),
    'country_code': countryCode,
    'state': state,
    '@type': constructor,
  };

  static OnRampPaymentAvailability? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampPaymentAvailability(
      isAllowed: (json['is_allowed'] as bool?) ?? false,
      isPurchaseAllowed: (json['is_purchase_allowed'] as bool?) ?? false,
      methods: List<OnRampPaymentMethod>.from(
        tdListFromJson(json['methods'])
            .map((item) => OnRampPaymentMethod.fromJson(tdMapFromJson(item)))
            .whereType<OnRampPaymentMethod>(),
      ),
      countryCode: (json['country_code'] as String?) ?? '',
      state: (json['state'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
