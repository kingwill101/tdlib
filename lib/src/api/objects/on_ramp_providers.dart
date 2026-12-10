import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of on-ramp providers
@immutable
final class OnRampProviders extends TdObject {
  OnRampProviders({required this.providers});

  /// [providers] A list of providers
  final List<OnRampProvider> providers;

  static const String constructor = 'onRampProviders';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'providers': providers.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static OnRampProviders? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampProviders(
      providers: List<OnRampProvider>.from(
        tdListFromJson(json['providers'])
            .map((item) => OnRampProvider.fromJson(tdMapFromJson(item)))
            .whereType<OnRampProvider>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
