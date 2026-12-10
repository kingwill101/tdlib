import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Crafts a new gift from other gifts that will be permanently lost
/// Returns [CraftGiftResult]
@immutable
final class CraftGift extends TdFunction {
  CraftGift({required this.receivedGiftIds});

  /// [receivedGiftIds] Identifiers of the gifts to use for crafting. In the
  /// case of a successful craft, the resulting gift will have the number of the
  /// first gift. Consequently, unless
  /// getOption("can_craft_with_minted_first_gift") is true, the first gift must
  /// not be minted, which means it must have an empty gift_address
  final List<String> receivedGiftIds;

  static const String constructor = 'craftGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'received_gift_ids': receivedGiftIds.map((item) => item).toList(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
