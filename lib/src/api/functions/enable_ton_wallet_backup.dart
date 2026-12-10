import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Enables backup of the TON wallet of the user. Works only if
/// tonWalletState.can_enable_backup is true
/// Returns [Ok]
@immutable
final class EnableTonWalletBackup extends TdFunction {
  EnableTonWalletBackup({required this.secretPhrase, this.proof});

  /// [secretPhrase] The secret phrase of the user's TON wallet as a
  /// space-separated list of words
  final String secretPhrase;

  /// [proof] Proof of the TON wallet ownership; use
  /// getTonWalletOwnershipProofChallenge to get a challenge for the proof
  final TonWalletOwnershipProof? proof;

  static const String constructor = 'enableTonWalletBackup';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'secret_phrase': secretPhrase,
    'proof': proof?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
