import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a transaction that must be sent from the TON wallet of the
/// current user to buy an upgraded gift on-chain,
@immutable
sealed class GiftOnChainSaleTransaction extends TdObject {
  const GiftOnChainSaleTransaction();

  static const String constructor = 'giftOnChainSaleTransaction';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [GiftOnChainSaleTransactionFixedPrice]
  /// [GiftOnChainSaleTransactionFragment]
  static GiftOnChainSaleTransaction? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case GiftOnChainSaleTransactionFixedPrice.constructor:
        return GiftOnChainSaleTransactionFixedPrice.fromJson(json);

      case GiftOnChainSaleTransactionFragment.constructor:
        return GiftOnChainSaleTransactionFragment.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The transaction for a gift sold on-chain using a fixed-price sale
/// contract. All messages must be signed and sent in one transfer in the
/// specified order. Use sendTonWalletTransaction with
/// regular_transaction_data and gasless_transaction_data created from
/// messages and gasless_messages respectively to send the transaction
@immutable
final class GiftOnChainSaleTransactionFixedPrice
    extends GiftOnChainSaleTransaction {
  GiftOnChainSaleTransactionFixedPrice({
    required this.saleAddress,
    required this.messages,
    required this.gaslessMessages,
  });

  /// [saleAddress] Address of the sale smart contract on the TON blockchain
  final String saleAddress;

  /// [messages] The messages that must be sent for a regular transfer
  final List<TonWalletMessage> messages;

  /// [gaslessMessages] The messages that must be sent for a gasless transfer
  /// instead of messages; empty if gasless transfer isn't available
  final List<TonWalletMessage> gaslessMessages;

  static const String constructor = 'giftOnChainSaleTransactionFixedPrice';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'sale_address': saleAddress,
    'messages': messages.map((item) => item.toJson()).toList(),
    'gasless_messages': gaslessMessages.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static GiftOnChainSaleTransactionFixedPrice? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainSaleTransactionFixedPrice(
      saleAddress: (json['sale_address'] as String?) ?? '',
      messages: List<TonWalletMessage>.from(
        tdListFromJson(json['messages'])
            .map((item) => TonWalletMessage.fromJson(tdMapFromJson(item)))
            .whereType<TonWalletMessage>(),
      ),
      gaslessMessages: List<TonWalletMessage>.from(
        tdListFromJson(json['gasless_messages'])
            .map((item) => TonWalletMessage.fromJson(tdMapFromJson(item)))
            .whereType<TonWalletMessage>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The transaction for a gift sold on-chain on Fragment. The transaction
/// consists of one message, which must be sent to nft_address with
/// gram_amount attached and with payload as the message body. Use
/// sendTonWalletTransaction to send the transaction
@immutable
final class GiftOnChainSaleTransactionFragment
    extends GiftOnChainSaleTransaction {
  GiftOnChainSaleTransactionFragment({
    required this.nftAddress,
    required this.payload,
    required this.gramAmount,
    required this.isGaslessTransferAvailable,
  });

  /// [nftAddress] Address on the TON blockchain to which the transaction must
  /// be sent
  final String nftAddress;

  /// [payload] Body of the transaction message; may be empty
  final String payload;

  /// [gramAmount] The amount that must be sent with the transaction, in the
  /// smallest units of TON Grams
  final int gramAmount;

  /// [isGaslessTransferAvailable] True, if the transaction can be sent as a
  /// gasless transfer
  final bool isGaslessTransferAvailable;

  static const String constructor = 'giftOnChainSaleTransactionFragment';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft_address': nftAddress,
    'payload': payload,
    'gram_amount': gramAmount.toString(),
    'is_gasless_transfer_available': isGaslessTransferAvailable,
    '@type': constructor,
  };

  static GiftOnChainSaleTransactionFragment? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainSaleTransactionFragment(
      nftAddress: (json['nft_address'] as String?) ?? '',
      payload: (json['payload'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      isGaslessTransferAvailable:
          (json['is_gasless_transfer_available'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
