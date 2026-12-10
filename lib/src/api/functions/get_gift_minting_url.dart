import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a URL for minting an upgraded gift as an NFT on the TON
/// blockchain; requires owner privileges for gifts owned by a chat. The user
/// must have a valid temporary password; see createTemporaryPassword
/// Returns [HttpUrl]
@immutable
final class GetGiftMintingUrl extends TdFunction {
  GetGiftMintingUrl({required this.receivedGiftId});

  /// [receivedGiftId] Identifier of the gift
  final String receivedGiftId;

  static const String constructor = 'getGiftMintingUrl';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'received_gift_id': receivedGiftId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
