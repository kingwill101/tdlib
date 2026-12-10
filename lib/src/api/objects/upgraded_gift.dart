import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes an upgraded gift that can be transferred to another owner or
/// minted as an NFT on the TON blockchain
@immutable
final class UpgradedGift extends TdObject {
  UpgradedGift({
    required this.id,
    required this.regularGiftId,
    required this.publisherChatId,
    required this.title,
    required this.name,
    required this.number,
    required this.totalUpgradedCount,
    required this.maxUpgradedCount,
    required this.isBurned,
    required this.isCrafted,
    required this.isPremium,
    required this.isThemeAvailable,
    required this.usedThemeChatId,
    this.hostId,
    this.ownerId,
    required this.ownerAddress,
    required this.ownerName,
    required this.giftAddress,
    required this.canBeTonWalletCardBackground,
    this.model,
    this.symbol,
    this.backdrop,
    this.originalDetails,
    this.colors,
    required this.usesOnChainResale,
    this.resaleParameters,
    required this.feeBasisPoints,
    required this.canSendPurchaseOffer,
    required this.minOnChainPurchaseOfferGramAmount,
    required this.craftProbabilityPerMille,
    required this.valueCurrency,
    required this.valueAmount,
    required this.valueUsdAmount,
  });

  /// [id] Unique identifier of the gift
  final int id;

  /// [regularGiftId] Unique identifier of the regular gift from which the gift
  /// was upgraded; may be 0 for a short period of time for old gifts from the
  /// database
  final int regularGiftId;

  /// [publisherChatId] Identifier of the chat that published the gift; 0 if
  /// none
  final int publisherChatId;

  /// [title] The title of the upgraded gift
  final String title;

  /// [name] Unique name of the upgraded gift that can be used with
  /// internalLinkTypeUpgradedGift or sendResoldGift
  final String name;

  /// [number] Unique number of the upgraded gift among gifts upgraded from the
  /// same gift
  final int number;

  /// [totalUpgradedCount] Total number of gifts that were upgraded from the
  /// same gift
  final int totalUpgradedCount;

  /// [maxUpgradedCount] The maximum number of gifts that can be upgraded from
  /// the same gift
  final int maxUpgradedCount;

  /// [isBurned] True, if the gift was used to craft another gift
  final bool isBurned;

  /// [isCrafted] True, if the gift was crafted from other gifts
  final bool isCrafted;

  /// [isPremium] True, if the original gift could have been bought only by
  /// Telegram Premium subscribers
  final bool isPremium;

  /// [isThemeAvailable] True, if the gift can be used to set a theme in a chat
  final bool isThemeAvailable;

  /// [usedThemeChatId] Identifier of the chat for which the gift is used to set
  /// a theme; 0 if none or the gift isn't owned by the current user
  final int usedThemeChatId;

  /// [hostId] Identifier of the user or the chat to which the minted gift is
  /// linked; may be null if none or unknown
  final MessageSender? hostId;

  /// [ownerId] Identifier of the user or the chat that owns the upgraded gift;
  /// may be null if none or unknown
  final MessageSender? ownerId;

  /// [ownerAddress] Address of the gift NFT owner on the TON blockchain; may be
  /// empty if none. Append the address to
  /// getOption("ton_blockchain_explorer_url") to get a link with information
  /// about the address
  final String ownerAddress;

  /// [ownerName] Name of the owner for the case when the owner identifier and
  /// address aren't known
  final String ownerName;

  /// [giftAddress] Address of the gift NFT on the TON blockchain; empty if the
  /// gift isn't minted. Append the address to
  /// getOption("ton_blockchain_explorer_url") to get a link with information
  /// about the address
  final String giftAddress;

  /// [canBeTonWalletCardBackground] True, if the gift NFT can be used as
  /// background_nft_address in setTonWalletCardStickers
  final bool canBeTonWalletCardBackground;

  /// [model] Model of the upgraded gift
  final UpgradedGiftModel? model;

  /// [symbol] Symbol of the upgraded gift
  final UpgradedGiftSymbol? symbol;

  /// [backdrop] Backdrop of the upgraded gift
  final UpgradedGiftBackdrop? backdrop;

  /// [originalDetails] Information about the originally sent gift; may be null
  /// if unknown
  final UpgradedGiftOriginalDetails? originalDetails;

  /// [colors] Colors that can be set for user's name, background of empty chat
  /// photo, replies to messages, and link previews; may be null if none or
  /// unknown
  final UpgradedGiftColors? colors;

  /// [usesOnChainResale] True, if the gift must be bought, put up for sale, and
  /// delisted using getGiftOnChainPurchaseTransaction,
  /// getGiftOnChainListingTransaction, and getGiftOnChainDelistingTransaction;
  /// otherwise, sendResoldGift and setGiftResalePrice must be used
  final bool usesOnChainResale;

  /// [resaleParameters] Resale parameters of the gift; may be null if resale
  /// isn't possible
  final GiftResaleParameters? resaleParameters;

  /// [feeBasisPoints] The fee for the sale of the gift, in basis points; 1
  /// basis point is 0.01%; 0 if unknown. The fee is deducted from the price
  /// received by the seller
  final int feeBasisPoints;

  /// [canSendPurchaseOffer] True, if an offer to purchase the gift can be sent
  /// using sendGiftPurchaseOffer
  final bool canSendPurchaseOffer;

  /// [minOnChainPurchaseOfferGramAmount] The minimum price for an on-chain
  /// offer to purchase the gift, in the smallest units of TON Grams; 0 if
  /// on-chain purchase offers can't be sent for the gift
  final int minOnChainPurchaseOfferGramAmount;

  /// [craftProbabilityPerMille] Probability that the gift adds to the chance of
  /// successful crafting of a new gift; 0 if the gift can't be used for
  /// crafting
  final int craftProbabilityPerMille;

  /// [valueCurrency] ISO 4217 currency code of the currency in which the value
  /// of the gift is represented; may be empty if unavailable
  final String valueCurrency;

  /// [valueAmount] Estimated value of the gift, in the smallest units of the
  /// currency; 0 if unavailable
  final int valueAmount;

  /// [valueUsdAmount] Estimated value of the gift in USD; in USD cents; 0 if
  /// unavailable
  final int valueUsdAmount;

  static const String constructor = 'upgradedGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id.toString(),
    'regular_gift_id': regularGiftId.toString(),
    'publisher_chat_id': publisherChatId,
    'title': title,
    'name': name,
    'number': number,
    'total_upgraded_count': totalUpgradedCount,
    'max_upgraded_count': maxUpgradedCount,
    'is_burned': isBurned,
    'is_crafted': isCrafted,
    'is_premium': isPremium,
    'is_theme_available': isThemeAvailable,
    'used_theme_chat_id': usedThemeChatId,
    'host_id': hostId?.toJson(),
    'owner_id': ownerId?.toJson(),
    'owner_address': ownerAddress,
    'owner_name': ownerName,
    'gift_address': giftAddress,
    'can_be_ton_wallet_card_background': canBeTonWalletCardBackground,
    'model': model?.toJson(),
    'symbol': symbol?.toJson(),
    'backdrop': backdrop?.toJson(),
    'original_details': originalDetails?.toJson(),
    'colors': colors?.toJson(),
    'uses_on_chain_resale': usesOnChainResale,
    'resale_parameters': resaleParameters?.toJson(),
    'fee_basis_points': feeBasisPoints,
    'can_send_purchase_offer': canSendPurchaseOffer,
    'min_on_chain_purchase_offer_gram_amount': minOnChainPurchaseOfferGramAmount
        .toString(),
    'craft_probability_per_mille': craftProbabilityPerMille,
    'value_currency': valueCurrency,
    'value_amount': valueAmount,
    'value_usd_amount': valueUsdAmount,
    '@type': constructor,
  };

  static UpgradedGift? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UpgradedGift(
      id: int.tryParse((json['id'] as dynamic)?.toString() ?? '') ?? 0,
      regularGiftId:
          int.tryParse(
            (json['regular_gift_id'] as dynamic)?.toString() ?? '',
          ) ??
          0,
      publisherChatId: (json['publisher_chat_id'] as int?) ?? 0,
      title: (json['title'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      number: (json['number'] as int?) ?? 0,
      totalUpgradedCount: (json['total_upgraded_count'] as int?) ?? 0,
      maxUpgradedCount: (json['max_upgraded_count'] as int?) ?? 0,
      isBurned: (json['is_burned'] as bool?) ?? false,
      isCrafted: (json['is_crafted'] as bool?) ?? false,
      isPremium: (json['is_premium'] as bool?) ?? false,
      isThemeAvailable: (json['is_theme_available'] as bool?) ?? false,
      usedThemeChatId: (json['used_theme_chat_id'] as int?) ?? 0,
      hostId: MessageSender.fromJson(tdMapFromJson(json['host_id'])),
      ownerId: MessageSender.fromJson(tdMapFromJson(json['owner_id'])),
      ownerAddress: (json['owner_address'] as String?) ?? '',
      ownerName: (json['owner_name'] as String?) ?? '',
      giftAddress: (json['gift_address'] as String?) ?? '',
      canBeTonWalletCardBackground:
          (json['can_be_ton_wallet_card_background'] as bool?) ?? false,
      model: UpgradedGiftModel.fromJson(tdMapFromJson(json['model'])),
      symbol: UpgradedGiftSymbol.fromJson(tdMapFromJson(json['symbol'])),
      backdrop: UpgradedGiftBackdrop.fromJson(tdMapFromJson(json['backdrop'])),
      originalDetails: UpgradedGiftOriginalDetails.fromJson(
        tdMapFromJson(json['original_details']),
      ),
      colors: UpgradedGiftColors.fromJson(tdMapFromJson(json['colors'])),
      usesOnChainResale: (json['uses_on_chain_resale'] as bool?) ?? false,
      resaleParameters: GiftResaleParameters.fromJson(
        tdMapFromJson(json['resale_parameters']),
      ),
      feeBasisPoints: (json['fee_basis_points'] as int?) ?? 0,
      canSendPurchaseOffer: (json['can_send_purchase_offer'] as bool?) ?? false,
      minOnChainPurchaseOfferGramAmount:
          int.tryParse(
            (json['min_on_chain_purchase_offer_gram_amount'] as dynamic)
                    ?.toString() ??
                '',
          ) ??
          0,
      craftProbabilityPerMille:
          (json['craft_probability_per_mille'] as int?) ?? 0,
      valueCurrency: (json['value_currency'] as String?) ?? '',
      valueAmount: (json['value_amount'] as int?) ?? 0,
      valueUsdAmount: (json['value_usd_amount'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
