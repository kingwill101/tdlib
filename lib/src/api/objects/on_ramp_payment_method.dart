import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a payment method of an on-ramp provider
@immutable
final class OnRampPaymentMethod extends TdObject {
  OnRampPaymentMethod({required this.name, required this.isAvailable});

  /// [name] Name of the method
  final String name;

  /// [isAvailable] True, if the method is available to the user
  final bool isAvailable;

  static const String constructor = 'onRampPaymentMethod';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'name': name,
    'is_available': isAvailable,
    '@type': constructor,
  };

  static OnRampPaymentMethod? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampPaymentMethod(
      name: (json['name'] as String?) ?? '',
      isAvailable: (json['is_available'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
