import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes type of transaction with a TON wallet
@immutable
sealed class TonWalletTransactionType extends TdObject {
  const TonWalletTransactionType();

  static const String constructor = 'tonWalletTransactionType';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonWalletTransactionTypeKeyChange]
  /// [TonWalletTransactionTypeNftTransfer]
  /// [TonWalletTransactionTypeOnRampDeposit]
  /// [TonWalletTransactionTypeTelegramGiftDelisting]
  /// [TonWalletTransactionTypeTelegramGiftListing]
  /// [TonWalletTransactionTypeTelegramGiftOfferAcceptance]
  /// [TonWalletTransactionTypeTelegramGiftOfferCancellation]
  /// [TonWalletTransactionTypeTelegramGiftOfferCreation]
  /// [TonWalletTransactionTypeTelegramGiftOfferDecline]
  /// [TonWalletTransactionTypeTelegramGiftOfferExpiration]
  /// [TonWalletTransactionTypeTelegramGiftPurchase]
  /// [TonWalletTransactionTypeTelegramGiftSale]
  /// [TonWalletTransactionTypeTelegramGiftTransfer]
  /// [TonWalletTransactionTypeTransfer]
  static TonWalletTransactionType? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonWalletTransactionTypeKeyChange.constructor:
        return TonWalletTransactionTypeKeyChange.fromJson(json);

      case TonWalletTransactionTypeNftTransfer.constructor:
        return TonWalletTransactionTypeNftTransfer.fromJson(json);

      case TonWalletTransactionTypeOnRampDeposit.constructor:
        return TonWalletTransactionTypeOnRampDeposit.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftDelisting.constructor:
        return TonWalletTransactionTypeTelegramGiftDelisting.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftListing.constructor:
        return TonWalletTransactionTypeTelegramGiftListing.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftOfferAcceptance.constructor:
        return TonWalletTransactionTypeTelegramGiftOfferAcceptance.fromJson(
          json,
        );

      case TonWalletTransactionTypeTelegramGiftOfferCancellation.constructor:
        return TonWalletTransactionTypeTelegramGiftOfferCancellation.fromJson(
          json,
        );

      case TonWalletTransactionTypeTelegramGiftOfferCreation.constructor:
        return TonWalletTransactionTypeTelegramGiftOfferCreation.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftOfferDecline.constructor:
        return TonWalletTransactionTypeTelegramGiftOfferDecline.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftOfferExpiration.constructor:
        return TonWalletTransactionTypeTelegramGiftOfferExpiration.fromJson(
          json,
        );

      case TonWalletTransactionTypeTelegramGiftPurchase.constructor:
        return TonWalletTransactionTypeTelegramGiftPurchase.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftSale.constructor:
        return TonWalletTransactionTypeTelegramGiftSale.fromJson(json);

      case TonWalletTransactionTypeTelegramGiftTransfer.constructor:
        return TonWalletTransactionTypeTelegramGiftTransfer.fromJson(json);

      case TonWalletTransactionTypeTransfer.constructor:
        return TonWalletTransactionTypeTransfer.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Change of the wallet key
@immutable
final class TonWalletTransactionTypeKeyChange extends TonWalletTransactionType {
  const TonWalletTransactionTypeKeyChange();

  static const String constructor = 'tonWalletTransactionTypeKeyChange';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonWalletTransactionTypeKeyChange? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const TonWalletTransactionTypeKeyChange();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A transfer of a TON NFT to or from the wallet
@immutable
final class TonWalletTransactionTypeNftTransfer
    extends TonWalletTransactionType {
  TonWalletTransactionTypeNftTransfer({
    this.nft,
    required this.isOutgoing,
    required this.comment,
    required this.isCommentEncrypted,
  });

  /// [nft] The transferred NFT
  final TonNft? nft;

  /// [isOutgoing] True, if the transfer is outgoing
  final bool isOutgoing;

  /// [comment] Comment added to the transaction
  final String comment;

  /// [isCommentEncrypted] True, if the comment is encrypted and must be
  /// decrypted using the user's private key
  final bool isCommentEncrypted;

  static const String constructor = 'tonWalletTransactionTypeNftTransfer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'is_outgoing': isOutgoing,
    'comment': comment,
    'is_comment_encrypted': isCommentEncrypted,
    '@type': constructor,
  };

  static TonWalletTransactionTypeNftTransfer? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeNftTransfer(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      isOutgoing: (json['is_outgoing'] as bool?) ?? false,
      comment: (json['comment'] as String?) ?? '',
      isCommentEncrypted: (json['is_comment_encrypted'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The transaction is a deposit from an on-ramp provider
@immutable
final class TonWalletTransactionTypeOnRampDeposit
    extends TonWalletTransactionType {
  TonWalletTransactionTypeOnRampDeposit({
    required this.amount,
    required this.providerName,
  });

  /// [amount] The received amount, in the smallest units of TON Grams
  final int amount;

  /// [providerName] Name of the on-ramp provider
  final String providerName;

  static const String constructor = 'tonWalletTransactionTypeOnRampDeposit';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'amount': amount.toString(),
    'provider_name': providerName,
    '@type': constructor,
  };

  static TonWalletTransactionTypeOnRampDeposit? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeOnRampDeposit(
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
      providerName: (json['provider_name'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A Telegram gift was removed from sale on the TON blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftDelisting
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftDelisting({
    this.nft,
    required this.amount,
  });

  /// [nft] The NFT removed from sale; may be null if unknown
  final TonNft? nft;

  /// [amount] The cost of the action including refunds, in the smallest units
  /// of TON Grams; negative for outgoing transactions
  final int amount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftDelisting';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'amount': amount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftDelisting? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftDelisting(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A Telegram gift was put up for sale on the TON blockchain or its price was
/// changed
@immutable
final class TonWalletTransactionTypeTelegramGiftListing
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftListing({
    this.nft,
    required this.oldPrice,
    required this.price,
    required this.amount,
  });

  /// [nft] The NFT put up for sale; may be null if unknown
  final TonNft? nft;

  /// [oldPrice] The previous price of the gift, in the smallest units of TON
  /// Grams; 0 if the gift wasn't on sale before
  final int oldPrice;

  /// [price] The new price of the gift, in the smallest units of TON Grams
  final int price;

  /// [amount] The cost of the action including refunds, in the smallest units
  /// of TON Grams; negative for outgoing transactions
  final int amount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftListing';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'old_price': oldPrice.toString(),
    'price': price.toString(),
    'amount': amount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftListing? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftListing(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      oldPrice:
          int.tryParse((json['old_price'] as dynamic)?.toString() ?? '') ?? 0,
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// An offer to buy a Telegram gift was accepted on the TON blockchain. The
/// buyer received the NFT and the seller received the price
@immutable
final class TonWalletTransactionTypeTelegramGiftOfferAcceptance
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftOfferAcceptance({
    this.nft,
    required this.isBuyer,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.serviceFeeAmount,
  });

  /// [nft] The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// [isBuyer] True, if the current user is the buyer of the NFT; otherwise,
  /// the current user is the seller of the NFT
  final bool isBuyer;

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// [counterpartyAddress] Address of the other party on the TON blockchain:
  /// the seller for the buyer and the buyer for the seller
  final String counterpartyAddress;

  /// [price] The price of the NFT without the service fee and blockchain fees,
  /// in the smallest units of TON Grams
  final int price;

  /// [serviceFeeAmount] The service fee for the offer, in the smallest units of
  /// TON Grams
  final int serviceFeeAmount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftOfferAcceptance';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'is_buyer': isBuyer,
    'offer_address': offerAddress,
    'counterparty_address': counterpartyAddress,
    'price': price.toString(),
    'service_fee_amount': serviceFeeAmount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftOfferAcceptance? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftOfferAcceptance(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      isBuyer: (json['is_buyer'] as bool?) ?? false,
      offerAddress: (json['offer_address'] as String?) ?? '',
      counterpartyAddress: (json['counterparty_address'] as String?) ?? '',
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      serviceFeeAmount:
          int.tryParse(
            (json['service_fee_amount'] as dynamic)?.toString() ?? '',
          ) ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// An offer to buy a Telegram gift was canceled by the buyer on the TON
/// blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftOfferCancellation
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftOfferCancellation({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
    required this.fineAmount,
  });

  /// [nft] The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// [counterpartyAddress] Address of the seller on the TON blockchain; may be
  /// empty if unknown
  final String counterpartyAddress;

  /// [price] The offered price for the NFT without the service fee and
  /// blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams
  final int refundAmount;

  /// [fineAmount] The fine for the cancellation of the offer, in the smallest
  /// units of TON Grams; -1 if unknown
  final int fineAmount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftOfferCancellation';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'offer_address': offerAddress,
    'counterparty_address': counterpartyAddress,
    'price': price.toString(),
    'refund_amount': refundAmount.toString(),
    'fine_amount': fineAmount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftOfferCancellation? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftOfferCancellation(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      offerAddress: (json['offer_address'] as String?) ?? '',
      counterpartyAddress: (json['counterparty_address'] as String?) ?? '',
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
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

/// An offer to buy a Telegram gift was created on the TON blockchain and the
/// funds were placed in escrow
@immutable
final class TonWalletTransactionTypeTelegramGiftOfferCreation
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftOfferCreation({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.amount,
    required this.serviceFeeAmount,
    required this.expirationDate,
  });

  /// [nft] The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// [counterpartyAddress] Address of the seller on the TON blockchain; may be
  /// empty if unknown
  final String counterpartyAddress;

  /// [price] The offered price for the NFT without the service fee and
  /// blockchain fees, in the smallest units of TON Grams
  final int price;

  /// [amount] The total amount placed in escrow, including the price, the
  /// service fee, and the rent and execution fees, in the smallest units of TON
  /// Grams
  final int amount;

  /// [serviceFeeAmount] The service fee for the offer, in the smallest units of
  /// TON Grams; included in amount
  final int serviceFeeAmount;

  /// [expirationDate] Point in time (Unix timestamp) when the offer expires; 0
  /// if unknown
  final int expirationDate;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftOfferCreation';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'offer_address': offerAddress,
    'counterparty_address': counterpartyAddress,
    'price': price.toString(),
    'amount': amount.toString(),
    'service_fee_amount': serviceFeeAmount.toString(),
    'expiration_date': expirationDate,
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftOfferCreation? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftOfferCreation(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      offerAddress: (json['offer_address'] as String?) ?? '',
      counterpartyAddress: (json['counterparty_address'] as String?) ?? '',
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
      serviceFeeAmount:
          int.tryParse(
            (json['service_fee_amount'] as dynamic)?.toString() ?? '',
          ) ??
          0,
      expirationDate: (json['expiration_date'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// An offer to buy a Telegram gift was declined by the owner of the NFT or
/// canceled by Telegram on the TON blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftOfferDecline
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftOfferDecline({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
  });

  /// [nft] The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// [counterpartyAddress] Address of the seller on the TON blockchain; may be
  /// empty if unknown
  final String counterpartyAddress;

  /// [price] The offered price for the NFT without the service fee and
  /// blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams
  final int refundAmount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftOfferDecline';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'offer_address': offerAddress,
    'counterparty_address': counterpartyAddress,
    'price': price.toString(),
    'refund_amount': refundAmount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftOfferDecline? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftOfferDecline(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      offerAddress: (json['offer_address'] as String?) ?? '',
      counterpartyAddress: (json['counterparty_address'] as String?) ?? '',
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// An offer to buy a Telegram gift has expired on the TON blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftOfferExpiration
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftOfferExpiration({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
  });

  /// [nft] The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// [offerAddress] Address of the smart contract of the offer on the TON
  /// blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// [counterpartyAddress] Address of the seller on the TON blockchain; may be
  /// empty if unknown
  final String counterpartyAddress;

  /// [price] The offered price for the NFT without the service fee and
  /// blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams
  final int refundAmount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftOfferExpiration';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'offer_address': offerAddress,
    'counterparty_address': counterpartyAddress,
    'price': price.toString(),
    'refund_amount': refundAmount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftOfferExpiration? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftOfferExpiration(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      offerAddress: (json['offer_address'] as String?) ?? '',
      counterpartyAddress: (json['counterparty_address'] as String?) ?? '',
      price: int.tryParse((json['price'] as dynamic)?.toString() ?? '') ?? 0,
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A Telegram gift was bought on the TON blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftPurchase
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftPurchase({
    this.nft,
    required this.amount,
  });

  /// [nft] The bought NFT; may be null if unknown
  final TonNft? nft;

  /// [amount] The amount paid for the gift, in the smallest units of TON Grams;
  /// always negative
  final int amount;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftPurchase';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'amount': amount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftPurchase? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftPurchase(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A Telegram gift was sold on the TON blockchain
@immutable
final class TonWalletTransactionTypeTelegramGiftSale
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftSale({this.nft, required this.amount});

  /// [nft] The sold NFT; may be null if unknown
  final TonNft? nft;

  /// [amount] The amount received for the gift, in the smallest units of TON
  /// Grams
  final int amount;

  static const String constructor = 'tonWalletTransactionTypeTelegramGiftSale';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'amount': amount.toString(),
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftSale? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftSale(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A Telegram gift was minted as a TON NFT directly to the wallet, or a
/// minted gift was linked to or unlinked from a Telegram account. Information
/// about the other user isn't available
@immutable
final class TonWalletTransactionTypeTelegramGiftTransfer
    extends TonWalletTransactionType {
  TonWalletTransactionTypeTelegramGiftTransfer({
    this.nft,
    required this.isOutgoing,
    required this.isSaved,
  });

  /// [nft] The minted or transferred NFT
  final TonNft? nft;

  /// [isOutgoing] True, if the transfer is from the wallet to Telegram
  final bool isOutgoing;

  /// [isSaved] True, if the gift was displayed on the current user's profile
  /// page before or after the transfer
  final bool isSaved;

  static const String constructor =
      'tonWalletTransactionTypeTelegramGiftTransfer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft': nft?.toJson(),
    'is_outgoing': isOutgoing,
    'is_saved': isSaved,
    '@type': constructor,
  };

  static TonWalletTransactionTypeTelegramGiftTransfer? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTelegramGiftTransfer(
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
      isOutgoing: (json['is_outgoing'] as bool?) ?? false,
      isSaved: (json['is_saved'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A transfer of TON Grams to or from the wallet
@immutable
final class TonWalletTransactionTypeTransfer extends TonWalletTransactionType {
  TonWalletTransactionTypeTransfer({
    required this.amount,
    required this.isGasless,
    required this.comment,
    required this.isCommentEncrypted,
  });

  /// [amount] The received amount, in the smallest units of TON Grams; negative
  /// for outgoing transactions
  final int amount;

  /// [isGasless] True, if the fee was paid by Telegram
  final bool isGasless;

  /// [comment] Comment added to the transaction
  final String comment;

  /// [isCommentEncrypted] True, if the comment is encrypted and must be
  /// decrypted using the user's private key
  final bool isCommentEncrypted;

  static const String constructor = 'tonWalletTransactionTypeTransfer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'amount': amount.toString(),
    'is_gasless': isGasless,
    'comment': comment,
    'is_comment_encrypted': isCommentEncrypted,
    '@type': constructor,
  };

  static TonWalletTransactionTypeTransfer? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionTypeTransfer(
      amount: int.tryParse((json['amount'] as dynamic)?.toString() ?? '') ?? 0,
      isGasless: (json['is_gasless'] as bool?) ?? false,
      comment: (json['comment'] as String?) ?? '',
      isCommentEncrypted: (json['is_comment_encrypted'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
