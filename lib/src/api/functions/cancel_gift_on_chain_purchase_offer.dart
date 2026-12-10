import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Cancels an on-chain gift purchase offer sent by the current user; can be
/// used only if getOption("can_use_ton_wallet"). A fine may be charged if the
/// offer is canceled before it expires. Returns the transaction that must be
/// sent from the TON wallet of the current user to cancel the offer. The
/// offer is canceled only after the transaction is executed on the TON
/// blockchain
/// Returns [GiftOnChainPurchaseOfferTransaction]
@immutable
final class CancelGiftOnChainPurchaseOffer extends TdFunction {
  CancelGiftOnChainPurchaseOffer({required this.messageId});

  /// [messageId] Identifier of the message
  /// messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  final int messageId;

  static const String constructor = 'cancelGiftOnChainPurchaseOffer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'message_id': messageId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
