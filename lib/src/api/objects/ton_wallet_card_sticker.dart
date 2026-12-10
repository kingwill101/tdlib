import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a sticker on a TON wallet card
@immutable
final class TonWalletCardSticker extends TdObject {
  TonWalletCardSticker({this.position, this.nft});

  /// [position] Position of the sticker on the card
  final AreaPosition? position;

  /// [nft] The NFT shown as the sticker. If nft.gift is non-null, then it is
  /// enough to draw the sticker and there is no need to download the media of
  /// the NFT
  final TonNft? nft;

  static const String constructor = 'tonWalletCardSticker';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'position': position?.toJson(),
    'nft': nft?.toJson(),
    '@type': constructor,
  };

  static TonWalletCardSticker? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletCardSticker(
      position: AreaPosition.fromJson(tdMapFromJson(json['position'])),
      nft: TonNft.fromJson(tdMapFromJson(json['nft'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
