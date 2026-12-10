import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a sticker to be placed on the TON wallet card of the current
/// user
@immutable
final class InputTonWalletCardSticker extends TdObject {
  InputTonWalletCardSticker({this.position, required this.nftAddress});

  /// [position] Position of the sticker on the card
  final AreaPosition? position;

  /// [nftAddress] Address of an NFT owned by the wallet, which is an upgraded
  /// gift; use getTonWalletNfts to get the list of owned NFTs
  final String nftAddress;

  static const String constructor = 'inputTonWalletCardSticker';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'position': position?.toJson(),
    'nft_address': nftAddress,
    '@type': constructor,
  };

  static InputTonWalletCardSticker? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return InputTonWalletCardSticker(
      position: AreaPosition.fromJson(tdMapFromJson(json['position'])),
      nftAddress: (json['nft_address'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
