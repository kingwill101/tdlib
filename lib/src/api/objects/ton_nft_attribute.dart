import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents an attribute of an NFT on the TON blockchain
@immutable
final class TonNftAttribute extends TdObject {
  TonNftAttribute({required this.traitType, required this.value});

  /// [traitType] Trait type
  final String traitType;

  /// [value] Value of the attribute
  final String value;

  static const String constructor = 'tonNftAttribute';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'trait_type': traitType,
    'value': value,
    '@type': constructor,
  };

  static TonNftAttribute? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonNftAttribute(
      traitType: (json['trait_type'] as String?) ?? '',
      value: (json['value'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
