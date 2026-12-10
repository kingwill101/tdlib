import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Disables backup of the TON wallet of the user using proof of wallet
/// ownership instead of the password. Works only if
/// tonWalletState.is_backup_enabled is true
/// Returns [Ok]
@immutable
final class DisableTonWalletBackupWithProof extends TdFunction {
  DisableTonWalletBackupWithProof({this.proof});

  /// [proof] Proof of the TON wallet ownership; use
  /// getTonWalletOwnershipProofChallenge to get a challenge for the proof
  final TonWalletOwnershipProof? proof;

  static const String constructor = 'disableTonWalletBackupWithProof';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'proof': proof?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
