import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of TON NFTs
@immutable
final class TonNfts extends TdObject {
  TonNfts({required this.nfts, required this.nextOffset});

  /// [nfts] List of NFTs
  final List<TonNft> nfts;

  /// [nextOffset] The offset for the next request. If empty, then there are no
  /// more results
  final String nextOffset;

  static const String constructor = 'tonNfts';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'nfts': nfts.map((item) => item.toJson()).toList(),
    'next_offset': nextOffset,
    '@type': constructor,
  };

  static TonNfts? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonNfts(
      nfts: List<TonNft>.from(
        tdListFromJson(json['nfts'])
            .map((item) => TonNft.fromJson(tdMapFromJson(item)))
            .whereType<TonNft>(),
      ),
      nextOffset: (json['next_offset'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
