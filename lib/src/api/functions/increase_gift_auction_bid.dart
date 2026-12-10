import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Increases a bid for an auction gift without changing the gift text and
/// receiver
/// Returns [Ok]
@immutable
final class IncreaseGiftAuctionBid extends TdFunction {
  IncreaseGiftAuctionBid({required this.giftId, required this.starCount});

  /// [giftId] Identifier of the gift to put the bid on
  final int giftId;

  /// [starCount] The number of Telegram Stars to put in the bid
  final int starCount;

  static const String constructor = 'increaseGiftAuctionBid';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_id': giftId,
    'star_count': starCount,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
