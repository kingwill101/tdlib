import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the auction state for a gift
/// Returns [GiftAuctionState]
@immutable
final class GetGiftAuctionState extends TdFunction {
  GetGiftAuctionState({required this.auctionId});

  /// [auctionId] Unique identifier of the auction
  final String auctionId;

  static const String constructor = 'getGiftAuctionState';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'auction_id': auctionId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
