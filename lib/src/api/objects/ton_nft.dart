import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents an NFT on the TON blockchain
@immutable
final class TonNft extends TdObject {
  TonNft({
    required this.collectionAddress,
    required this.address,
    required this.ownerAddress,
    required this.index,
    required this.name,
    required this.description,
    this.image,
    this.thumbnail,
    this.content,
    this.sticker,
    required this.attributes,
    this.extra,
    this.gift,
  });

  /// [collectionAddress] Address of the collection to which the NFT belongs;
  /// may be empty if unknown
  final String collectionAddress;

  /// [address] Address of the NFT
  final String address;

  /// [ownerAddress] Address of the owner of the NFT
  final String ownerAddress;

  /// [index] Index of the NFT among all NFTs from the collection as a decimal
  /// number
  final String index;

  /// [name] Name of the NFT
  final String name;

  /// param_[description] Description of the NFT
  final String description;

  /// [image] Image of the NFT; may be null if none
  final PhotoSize? image;

  /// [thumbnail] Thumbnail of the NFT; may be null if none
  final PhotoSize? thumbnail;

  /// [content] Content of the NFT; may be null if none
  final Document? content;

  /// [sticker] Sticker of the NFT; may be null if none
  final Sticker? sticker;

  /// [attributes] Attributes of the NFT
  final List<TonNftAttribute> attributes;

  /// [extra] Additional data about the NFT; may be null if none
  final JsonValue? extra;

  /// [gift] The upgraded gift corresponding to the NFT; may be null if none.
  /// Information about the owner of the gift isn't available. Original details
  /// of the gift are available only to the sender and the receiver of the
  /// original gift
  final UpgradedGift? gift;

  static const String constructor = 'tonNft';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'collection_address': collectionAddress,
    'address': address,
    'owner_address': ownerAddress,
    'index': index,
    'name': name,
    'description': description,
    'image': image?.toJson(),
    'thumbnail': thumbnail?.toJson(),
    'content': content?.toJson(),
    'sticker': sticker?.toJson(),
    'attributes': attributes.map((item) => item.toJson()).toList(),
    'extra': extra?.toJson(),
    'gift': gift?.toJson(),
    '@type': constructor,
  };

  static TonNft? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonNft(
      collectionAddress: (json['collection_address'] as String?) ?? '',
      address: (json['address'] as String?) ?? '',
      ownerAddress: (json['owner_address'] as String?) ?? '',
      index: (json['index'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      image: PhotoSize.fromJson(tdMapFromJson(json['image'])),
      thumbnail: PhotoSize.fromJson(tdMapFromJson(json['thumbnail'])),
      content: Document.fromJson(tdMapFromJson(json['content'])),
      sticker: Sticker.fromJson(tdMapFromJson(json['sticker'])),
      attributes: List<TonNftAttribute>.from(
        tdListFromJson(json['attributes'])
            .map((item) => TonNftAttribute.fromJson(tdMapFromJson(item)))
            .whereType<TonNftAttribute>(),
      ),
      extra: JsonValue.fromJson(tdMapFromJson(json['extra'])),
      gift: UpgradedGift.fromJson(tdMapFromJson(json['gift'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
