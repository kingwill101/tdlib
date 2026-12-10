import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a transaction that must be sent from the TON wallet of the current
/// user to put an upgraded gift for which upgradedGift.uses_on_chain_resale
/// is true up for sale, or to change the price of a gift for which
/// giftResaleParameters.is_fixed_on_chain and
/// giftResaleParameters.can_be_managed are true; can be used only if
/// getOption("can_use_ton_wallet"). The type of the sale is chosen by the
/// server. The gift is put up for sale only after the transaction is executed
/// on the TON blockchain and the sale smart contract confirms that it has
/// received the gift. The price of the gift minus the fee specified in
/// upgradedGift.fee_basis_points will be received by the TON wallet of the
/// current user when the gift is sold. If
/// giftResaleParameters.is_fixed_on_chain is false, then the current sale
/// must be canceled first using getGiftOnChainDelistingTransaction to change
/// the price of the gift
/// Returns [GiftOnChainSaleTransaction]
@immutable
final class GetGiftOnChainListingTransaction extends TdFunction {
  GetGiftOnChainListingTransaction({
    required this.giftName,
    required this.gramAmount,
  });

  /// [giftName] Name of the upgraded gift
  final String giftName;

  /// [gramAmount] The price of the gift that the buyer will pay, in the
  /// smallest units of TON Grams. The price in 1/100 of a Gram must be in the
  /// range
  /// getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
  final int gramAmount;

  static const String constructor = 'getGiftOnChainListingTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_name': giftName,
    'gram_amount': gramAmount,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
