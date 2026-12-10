import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information needed to deposit an upgraded gift from the TON
/// wallet of the current user to a Telegram account. The gift must be
/// transferred by an internal message from the wallet to nft_address with
/// gram_amount attached and with payload as the message body. Use
/// sendTonWalletTransaction to send the message
@immutable
final class UpgradedGiftDepositInfo extends TdObject {
  UpgradedGiftDepositInfo({
    required this.nftAddress,
    required this.payload,
    required this.gramAmount,
  });

  /// [nftAddress] Address on the TON blockchain to which the message must be
  /// sent
  final String nftAddress;

  /// [payload] Body of the NFT transfer message
  final String payload;

  /// [gramAmount] The amount that must be attached to the message to cover
  /// fees, in the smallest units of TON Grams; the excess amount will be
  /// returned to the wallet
  final int gramAmount;

  static const String constructor = 'upgradedGiftDepositInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nft_address': nftAddress,
    'payload': payload,
    'gram_amount': gramAmount.toString(),
    '@type': constructor,
  };

  static UpgradedGiftDepositInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UpgradedGiftDepositInfo(
      nftAddress: (json['nft_address'] as String?) ?? '',
      payload: (json['payload'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
