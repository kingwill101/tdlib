import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Replaces the current TON wallet with another existing v6r2 wallet or
/// changes the private key of the current TON wallet; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [Ok]
@immutable
final class ReplaceTonWallet extends TdFunction {
  ReplaceTonWallet({
    required this.password,
    required this.anchorPublicKey,
    this.proof,
  });

  /// [password] Password of the current user; pass an empty string unless an
  /// error with a message "PASSWORD_MISSING" was received for a passwordless
  /// request
  final String password;

  /// [anchorPublicKey] Original public key of the new TON wallet
  final String anchorPublicKey;

  /// [proof] Proof of ownership of the new private key of the TON wallet; use
  /// getTonWalletOwnershipProofChallenge to get a challenge for the proof
  final TonWalletOwnershipProof? proof;

  static const String constructor = 'replaceTonWallet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'password': password,
    'anchor_public_key': anchorPublicKey,
    'proof': proof?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
