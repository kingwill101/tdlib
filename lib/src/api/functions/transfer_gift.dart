import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends an upgraded gift to another user or channel chat
/// Returns [Ok]
@immutable
final class TransferGift extends TdFunction {
  TransferGift({
    this.businessConnectionId,
    required this.receivedGiftId,
    this.newOwnerId,
    required this.starCount,
  });

  /// [businessConnectionId] Unique identifier of the business connection on
  /// behalf of which to send the request; for bots only
  final String? businessConnectionId;

  /// [receivedGiftId] Identifier of the gift
  final String receivedGiftId;

  /// [newOwnerId] Identifier of the user or the channel chat that will receive
  /// the gift
  final MessageSender? newOwnerId;

  /// [starCount] The Telegram Star amount that must be paid for the transfer
  final int starCount;

  static const String constructor = 'transferGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'business_connection_id': businessConnectionId,
    'received_gift_id': receivedGiftId,
    'new_owner_id': newOwnerId?.toJson(),
    'star_count': starCount,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
