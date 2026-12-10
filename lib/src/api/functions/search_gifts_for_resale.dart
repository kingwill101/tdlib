import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns upgraded gifts that can be bought from other owners using
/// sendResoldGift or getGiftOnChainPurchaseTransaction
/// Returns [GiftsForResale]
@immutable
final class SearchGiftsForResale extends TdFunction {
  SearchGiftsForResale({
    required this.giftId,
    this.order,
    required this.forCrafting,
    required this.forStars,
    required this.forGrams,
    required this.forFragment,
    required this.attributes,
    required this.offset,
    required this.limit,
  });

  /// [giftId] Identifier of the regular gift that was upgraded to a unique gift
  final int giftId;

  /// [order] Order in which the results will be sorted
  final GiftForResaleOrder? order;

  /// [forCrafting] Pass true to get only gifts suitable for crafting
  final bool forCrafting;

  /// [forStars] Pass true to get gifts that can be bought using Telegram Stars.
  /// If none of for_stars, for_grams, and for_fragment is true, then gifts that
  /// can be bought using Telegram Stars or TON Grams are returned, except gifts
  /// sold on-chain. The filter must be shown only if
  /// getOption("show_gift_resale_star_filter") is true and must be selected by
  /// default if getOption("select_gift_resale_star_filter_by_default") is true
  final bool forStars;

  /// [forGrams] Pass true to get gifts that can be bought using TON Grams,
  /// including gifts sold on-chain using a fixed-price sale contract if
  /// getOption("can_buy_on_chain_fixed_price_gifts") is true. The filter must
  /// be shown only if getOption("show_gift_resale_gram_filter") is true and
  /// must be selected by default if
  /// getOption("select_gift_resale_gram_filter_by_default") is true
  final bool forGrams;

  /// [forFragment] Pass true to get gifts sold on-chain on Fragment; may be
  /// true only if getOption("can_buy_on_chain_gifts") is true. Must be false if
  /// for_crafting is true or if the gift will be bought for another user or a
  /// channel chat
  final bool forFragment;

  /// [attributes] Attributes used to filter gifts. If multiple attributes of
  /// the same type are specified, then all of them are allowed. If no
  /// attributes of a specific type are specified, then all values for this
  /// attribute type are allowed
  final List<UpgradedGiftAttributeId> attributes;

  /// [offset] Offset of the first entry to return as received from the previous
  /// request with the same order and attributes; use an empty string to get the
  /// first chunk of results
  final String offset;

  /// [limit] The maximum number of gifts to return
  final int limit;

  static const String constructor = 'searchGiftsForResale';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_id': giftId,
    'order': order?.toJson(),
    'for_crafting': forCrafting,
    'for_stars': forStars,
    'for_grams': forGrams,
    'for_fragment': forFragment,
    'attributes': attributes.map((item) => item.toJson()).toList(),
    'offset': offset,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
