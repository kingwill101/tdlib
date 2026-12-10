import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the list of stickers on the TON wallet card of the current user;
/// can be used only if getOption("can_use_ton_wallet"). The whole list of
/// stickers is replaced. The request can take up to 20 seconds to complete,
/// so it must be called only on an explicit user action. Stickers are removed
/// automatically if the corresponding NFT leaves the wallet or the wallet is
/// replaced. Returns the updated card
/// Returns [TonWalletCard]
@immutable
final class SetTonWalletCardStickers extends TdFunction {
  SetTonWalletCardStickers({
    required this.stickers,
    required this.backgroundNftAddress,
  });

  /// [stickers] The new list of stickers; pass an empty list to remove all
  /// stickers. Up to 10 stickers can be added. Each NFT can be used only once
  final List<InputTonWalletCardSticker> stickers;

  /// [backgroundNftAddress] Address of the NFT from the new list of stickers,
  /// whose colors will be used for the card background; pass an empty string to
  /// use the default background. The NFT must correspond to an upgraded gift
  /// with can_be_ton_wallet_card_background == true
  final String backgroundNftAddress;

  static const String constructor = 'setTonWalletCardStickers';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'stickers': stickers.map((item) => item.toJson()).toList(),
    'background_nft_address': backgroundNftAddress,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
