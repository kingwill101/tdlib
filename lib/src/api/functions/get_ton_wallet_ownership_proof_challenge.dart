import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a challenge that may be used to prove ownership of a TON wallet;
/// can be used only if getOption("can_use_ton_wallet")
/// Returns [TonWalletOwnershipProofChallenge]
@immutable
final class GetTonWalletOwnershipProofChallenge extends TdFunction {
  const GetTonWalletOwnershipProofChallenge();

  static const String constructor = 'getTonWalletOwnershipProofChallenge';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
