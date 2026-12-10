import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes a gift without receiving Telegram Stars for it. Use
/// receivedGift.can_be_deleted or messageGift.can_be_deleted to check whether
/// the gift can be deleted. The gift may be deleted even if it can still be
/// sold using sellGift
/// Returns [Ok]
@immutable
final class DeleteGift extends TdFunction {
  DeleteGift({this.businessConnectionId, required this.receivedGiftId});

  /// [businessConnectionId] Unique identifier of the business connection on
  /// behalf of which to send the request; for bots only
  final String? businessConnectionId;

  /// [receivedGiftId] Identifier of the gift
  final String receivedGiftId;

  static const String constructor = 'deleteGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'business_connection_id': businessConnectionId,
    'received_gift_id': receivedGiftId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
