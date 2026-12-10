import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends a transaction signed by the application from the TON wallet of the
/// current user without adding a message about it to any chat; can be used
/// only if getOption("can_use_ton_wallet"). Use the method to send
/// transactions described by upgradedGiftDepositInfo,
/// giftOnChainPurchaseOfferTransaction, and GiftOnChainSaleTransaction
/// objects
/// Returns [TonWalletTransferResult]
@immutable
final class SendTonWalletTransaction extends TdFunction {
  SendTonWalletTransaction({
    required this.regularTransactionData,
    required this.gaslessTransactionData,
  });

  /// [regularTransactionData] Serialized signed data for a regular transaction
  final String regularTransactionData;

  /// [gaslessTransactionData] Serialized signed data for a gasless transaction;
  /// pass an empty string to force a regular transaction
  final String gaslessTransactionData;

  static const String constructor = 'sendTonWalletTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'regular_transaction_data': regularTransactionData,
    'gasless_transaction_data': gaslessTransactionData,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
