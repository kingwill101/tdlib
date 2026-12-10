import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends an on-chain offer to purchase an upgraded gift for TON Grams; can be
/// used only if getOption("can_use_ton_wallet"). Returns the transaction that
/// must be sent from the TON wallet of the current user to create the offer.
/// The offer is created only after the transaction is executed on the TON
/// blockchain
/// Returns [GiftOnChainPurchaseOfferTransaction]
@immutable
final class SendGiftOnChainPurchaseOffer extends TdFunction {
  SendGiftOnChainPurchaseOffer({
    required this.giftName,
    required this.gramAmount,
    required this.duration,
  });

  /// [giftName] Name of the upgraded gift
  final String giftName;

  /// [gramAmount] The price offered for the gift, in the smallest units of TON
  /// Grams; must be at least
  /// upgradedGift.min_on_chain_purchase_offer_gram_amount
  final int gramAmount;

  /// [duration] Duration of the offer, in seconds; must be one of 21600, 43200,
  /// 86400, 129600, 172800, or 259200
  final int duration;

  static const String constructor = 'sendGiftOnChainPurchaseOffer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_name': giftName,
    'gram_amount': gramAmount,
    'duration': duration,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
