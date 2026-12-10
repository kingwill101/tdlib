import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sells a gift for Telegram Stars. Use receivedGift.sell_star_count or
/// messageGift.sell_star_count to check whether the gift is sellable. A gift
/// can be sold if it is sellable and not more than
/// getOption("gift_sell_period") seconds have passed since the gift was sent
/// Returns [Ok]
@immutable
final class SellGift extends TdFunction {
  SellGift({this.businessConnectionId, required this.receivedGiftId});

  /// [businessConnectionId] Unique identifier of the business connection on
  /// behalf of which to send the request; for bots only
  final String? businessConnectionId;

  /// [receivedGiftId] Identifier of the gift
  final String receivedGiftId;

  static const String constructor = 'sellGift';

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
