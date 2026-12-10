import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a proof of TON wallet ownership
@immutable
final class TonWalletOwnershipProof extends TdObject {
  TonWalletOwnershipProof({
    required this.publicKey,
    required this.timestamp,
    required this.signature,
  });

  /// [publicKey] Public key of the wallet
  final String publicKey;

  /// [timestamp] The current Unix timestamp that was used to create the proof
  final int timestamp;

  /// [signature] The signature proving the ownership
  final String signature;

  static const String constructor = 'tonWalletOwnershipProof';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'public_key': publicKey,
    'timestamp': timestamp,
    'signature': signature,
    '@type': constructor,
  };

  static TonWalletOwnershipProof? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletOwnershipProof(
      publicKey: (json['public_key'] as String?) ?? '',
      timestamp: (json['timestamp'] as int?) ?? 0,
      signature: (json['signature'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
