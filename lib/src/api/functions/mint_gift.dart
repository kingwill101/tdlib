import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Mints an upgraded gift as an NFT on the TON blockchain and sends the NFT
/// directly to the TON wallet of the current user, which is created
/// automatically if the user has no wallet yet; requires owner privileges for
/// gifts owned by a chat. The user must have a valid temporary password; see
/// createTemporaryPassword. Minting is irreversible. The NFT will be received
/// by the wallet in a few seconds after the request succeeds
/// Returns [Ok]
@immutable
final class MintGift extends TdFunction {
  MintGift({required this.receivedGiftId, required this.keepOnProfile});

  /// [receivedGiftId] Identifier of the gift
  final String receivedGiftId;

  /// [keepOnProfile] Pass true to keep the gift displayed on the user's or the
  /// chat's profile page after minting
  final bool keepOnProfile;

  static const String constructor = 'mintGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'received_gift_id': receivedGiftId,
    'keep_on_profile': keepOnProfile,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
