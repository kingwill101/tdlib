import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Accepts an on-chain gift purchase offer received by the current user; can
/// be used only if getOption("can_use_ton_wallet"). The gift must not be
/// listed for sale. Other offers for the gift will be canceled after the gift
/// is sold. Returns the transaction that must be sent from the TON wallet of
/// the current user to accept the offer. The offer is accepted only after the
/// transaction is executed on the TON blockchain and the gift is transferred
/// to the buyer
/// Returns [GiftOnChainPurchaseOfferTransaction]
@immutable
final class AcceptGiftOnChainPurchaseOffer extends TdFunction {
  AcceptGiftOnChainPurchaseOffer({required this.messageId});

  /// [messageId] Identifier of the message
  /// messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  final int messageId;

  static const String constructor = 'acceptGiftOnChainPurchaseOffer';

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
