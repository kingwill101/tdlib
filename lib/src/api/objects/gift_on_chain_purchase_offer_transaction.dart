import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about a transaction that must be sent from the TON
/// wallet of the current user to send, accept, or cancel an on-chain gift
/// purchase offer. Use sendTonWalletTransaction with regular_transaction_data
/// and gasless_transaction_data created from message and gasless_message
/// respectively to send the transaction. Successful sending of the
/// transaction doesn't mean that the operation was completed; the result of
/// the operation must be checked in the corresponding
/// messageUpgradedGiftOnChainPurchaseOffer message in the chat 777000
@immutable
final class GiftOnChainPurchaseOfferTransaction extends TdObject {
  GiftOnChainPurchaseOfferTransaction({
    required this.offerAddress,
    required this.expirationDate,
    this.message,
    this.gaslessMessage,
    required this.rentBudgetAmount,
    required this.executionAllowanceAmount,
    required this.forwardAmount,
    required this.fineAmount,
  });

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain
  final String offerAddress;

  /// [expirationDate] Point in time (Unix timestamp) when the offer will expire
  final int expirationDate;

  /// [message] The message that must be sent for a regular transfer
  final TonWalletMessage? message;

  /// [gaslessMessage] The message that must be sent for a gasless transfer; may
  /// be null if gasless transfer isn't available
  final TonWalletMessage? gaslessMessage;

  /// [rentBudgetAmount] The amount included in the message for rent of the
  /// offer smart contract, in the smallest units of TON Grams; 0 if none
  final int rentBudgetAmount;

  /// [executionAllowanceAmount] The amount included in the message for
  /// execution of the offer smart contract, in the smallest units of TON Grams;
  /// 0 if none
  final int executionAllowanceAmount;

  /// [forwardAmount] The amount forwarded with the gift transfer on acceptance
  /// of the offer, in the smallest units of TON Grams; 0 if none
  final int forwardAmount;

  /// [fineAmount] The expected fine for cancellation of the offer, in the
  /// smallest units of TON Grams; 0 if none. The final fine will be known after
  /// the cancellation is executed on the TON blockchain
  final int fineAmount;

  static const String constructor = 'giftOnChainPurchaseOfferTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'offer_address': offerAddress,
    'expiration_date': expirationDate,
    'message': message?.toJson(),
    'gasless_message': gaslessMessage?.toJson(),
    'rent_budget_amount': rentBudgetAmount.toString(),
    'execution_allowance_amount': executionAllowanceAmount.toString(),
    'forward_amount': forwardAmount.toString(),
    'fine_amount': fineAmount.toString(),
    '@type': constructor,
  };

  static GiftOnChainPurchaseOfferTransaction? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainPurchaseOfferTransaction(
      offerAddress: (json['offer_address'] as String?) ?? '',
      expirationDate: (json['expiration_date'] as int?) ?? 0,
      message: TonWalletMessage.fromJson(tdMapFromJson(json['message'])),
      gaslessMessage: TonWalletMessage.fromJson(
        tdMapFromJson(json['gasless_message']),
      ),
      rentBudgetAmount:
          int.tryParse(
            (json['rent_budget_amount'] as dynamic)?.toString() ?? '',
          ) ??
          0,
      executionAllowanceAmount:
          int.tryParse(
            (json['execution_allowance_amount'] as dynamic)?.toString() ?? '',
          ) ??
          0,
      forwardAmount:
          int.tryParse((json['forward_amount'] as dynamic)?.toString() ?? '') ??
          0,
      fineAmount:
          int.tryParse((json['fine_amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
