import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Withdraws all available TON Grams of the current user directly to the TON
/// wallet of the current user, which is created automatically if the user has
/// no wallet yet. The user must have a valid temporary password; see
/// createTemporaryPassword. If the wallet is being created, then the request
/// fails with the error "WALLET_CREATING" and must be repeated later. The
/// withdrawal is completed only after the transaction is confirmed on the TON
/// blockchain
/// Returns [Ok]
@immutable
final class WithdrawGrams extends TdFunction {
  const WithdrawGrams();

  static const String constructor = 'withdrawGrams';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
