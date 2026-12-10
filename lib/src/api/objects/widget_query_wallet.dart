import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes the user's TON wallet used in a widget query
@immutable
final class WidgetQueryWallet extends TdObject {
  WidgetQueryWallet({
    required this.address,
    required this.gramAmount,
    required this.publicKey,
    required this.stateInit,
  });

  /// [address] Address of the wallet
  final String address;

  /// [gramAmount] Balance of the wallet, in the smallest units of TON Grams
  final int gramAmount;

  /// [publicKey] Public key of the wallet; may be empty if unknown
  final String publicKey;

  /// [stateInit] Serialized StateInit of the wallet contract; must be empty if
  /// and only if public_key is empty
  final String stateInit;

  static const String constructor = 'widgetQueryWallet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'address': address,
    'gram_amount': gramAmount.toString(),
    'public_key': publicKey,
    'state_init': stateInit,
    '@type': constructor,
  };

  static WidgetQueryWallet? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetQueryWallet(
      address: (json['address'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      publicKey: (json['public_key'] as String?) ?? '',
      stateInit: (json['state_init'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
