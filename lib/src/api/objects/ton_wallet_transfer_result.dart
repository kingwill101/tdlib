import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents result of sending a transaction from the current user's TON
/// wallet
@immutable
final class TonWalletTransferResult extends TdObject {
  TonWalletTransferResult({
    required this.isGasless,
    required this.msgHash,
    this.transaction,
  });

  /// [isGasless] True, if the transfer is gasless
  final bool isGasless;

  /// [msgHash] Unique identifier of the sent message; use
  /// getTonWalletTransactionByMsgHash to poll information about the transaction
  final String msgHash;

  /// [transaction] The completed transaction; may be null if the transaction is
  /// still pending
  final TonWalletTransaction? transaction;

  static const String constructor = 'tonWalletTransferResult';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'is_gasless': isGasless,
    'msg_hash': msgHash,
    'transaction': transaction?.toJson(),
    '@type': constructor,
  };

  static TonWalletTransferResult? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletTransferResult(
      isGasless: (json['is_gasless'] as bool?) ?? false,
      msgHash: (json['msg_hash'] as String?) ?? '',
      transaction: TonWalletTransaction.fromJson(
        tdMapFromJson(json['transaction']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
