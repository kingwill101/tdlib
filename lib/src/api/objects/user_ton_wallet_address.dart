import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains TON wallet address of a user
@immutable
final class UserTonWalletAddress extends TdObject {
  UserTonWalletAddress({
    required this.userId,
    required this.walletAddress,
    required this.publicKey,
  });

  /// [userId] Identifier of the user; 0 if unknown
  final int userId;

  /// [walletAddress] Address of the user's wallet on the TON blockchain
  final String walletAddress;

  /// [publicKey] Public key of the user
  final String publicKey;

  static const String constructor = 'userTonWalletAddress';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'wallet_address': walletAddress,
    'public_key': publicKey,
    '@type': constructor,
  };

  static UserTonWalletAddress? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UserTonWalletAddress(
      userId: (json['user_id'] as int?) ?? 0,
      walletAddress: (json['wallet_address'] as String?) ?? '',
      publicKey: (json['public_key'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
