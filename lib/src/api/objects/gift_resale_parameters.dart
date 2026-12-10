import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes parameters of a unique gift available for resale
@immutable
final class GiftResaleParameters extends TdObject {
  GiftResaleParameters({
    required this.starCount,
    required this.gramCentCount,
    required this.gramAmount,
    required this.gramOnly,
    required this.isFixedOnChain,
    required this.canBeManaged,
  });

  /// [starCount] Resale price of the gift in Telegram Stars
  final int starCount;

  /// [gramCentCount] Resale price of the gift in 1/100 of a TON Gram
  final int gramCentCount;

  /// [gramAmount] Exact resale price of the gift, in the smallest units of TON
  /// Grams; must be passed to getGiftOnChainPurchaseTransaction if
  /// upgradedGift.uses_on_chain_resale is true
  final int gramAmount;

  /// [gramOnly] True, if the gift can be bought only using Grams
  final bool gramOnly;

  /// [isFixedOnChain] True, if the gift is sold on-chain using a fixed-price
  /// sale contract
  final bool isFixedOnChain;

  /// [canBeManaged] True, if the sale of the gift is managed by the current
  /// user. If upgradedGift.uses_on_chain_resale is true, then the sale can be
  /// canceled using getGiftOnChainDelistingTransaction, and the price can be
  /// changed using getGiftOnChainListingTransaction if is_fixed_on_chain is
  /// true. Otherwise, the price can be changed and the sale can be canceled
  /// using setGiftResalePrice
  final bool canBeManaged;

  static const String constructor = 'giftResaleParameters';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'star_count': starCount,
    'gram_cent_count': gramCentCount,
    'gram_amount': gramAmount.toString(),
    'gram_only': gramOnly,
    'is_fixed_on_chain': isFixedOnChain,
    'can_be_managed': canBeManaged,
    '@type': constructor,
  };

  static GiftResaleParameters? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return GiftResaleParameters(
      starCount: (json['star_count'] as int?) ?? 0,
      gramCentCount: (json['gram_cent_count'] as int?) ?? 0,
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      gramOnly: (json['gram_only'] as bool?) ?? false,
      isFixedOnChain: (json['is_fixed_on_chain'] as bool?) ?? false,
      canBeManaged: (json['can_be_managed'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
