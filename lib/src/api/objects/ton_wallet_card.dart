import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a TON wallet card, which is shown on the profile page of a user
/// to everyone
@immutable
final class TonWalletCard extends TdObject {
  TonWalletCard({
    required this.address,
    required this.gramAmount,
    required this.stickers,
    required this.backgroundNftAddress,
  });

  /// [address] Address of the wallet
  final String address;

  /// [gramAmount] Balance of the wallet, in the smallest units of TON Grams;
  /// may be slightly outdated
  final int gramAmount;

  /// [stickers] Stickers placed on the card
  final List<TonWalletCardSticker> stickers;

  /// [backgroundNftAddress] Address of the NFT of one of the stickers, whose
  /// colors must be used for the card background; may be empty if the default
  /// background must be used
  final String backgroundNftAddress;

  static const String constructor = 'tonWalletCard';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'address': address,
    'gram_amount': gramAmount.toString(),
    'stickers': stickers.map((item) => item.toJson()).toList(),
    'background_nft_address': backgroundNftAddress,
    '@type': constructor,
  };

  static TonWalletCard? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletCard(
      address: (json['address'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      stickers: List<TonWalletCardSticker>.from(
        tdListFromJson(json['stickers'])
            .map((item) => TonWalletCardSticker.fromJson(tdMapFromJson(item)))
            .whereType<TonWalletCardSticker>(),
      ),
      backgroundNftAddress: (json['background_nft_address'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
