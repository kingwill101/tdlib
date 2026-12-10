import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends an upgraded gift that is available for resale to another user or
/// channel chat; gifts already owned by the current user must be transferred
/// using transferGift and can't be passed to the method. Gifts for which
/// upgradedGift.uses_on_chain_resale is true must be bought using
/// getGiftOnChainPurchaseTransaction
/// Returns [GiftResaleResult]
@immutable
final class SendResoldGift extends TdFunction {
  SendResoldGift({
    required this.giftName,
    this.ownerId,
    this.price,
    this.text,
    required this.isPrivate,
  });

  /// [giftName] Name of the upgraded gift to send
  final String giftName;

  /// [ownerId] Identifier of the user or the channel chat that will receive the
  /// gift
  final MessageSender? ownerId;

  /// [price] The price that the user agreed to pay for the gift
  final GiftResalePrice? price;

  /// [text] Text to show along with the gift;
  /// 0-getOption("gift_text_length_max") characters. Only Bold, Italic,
  /// Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are
  /// allowed. Must be empty if the receiver enabled paid messages and the price
  /// of the gift is less than the price of a paid message to the user
  final FormattedText? text;

  /// [isPrivate] Pass true to show the gift text and sender only to the gift
  /// receiver; otherwise, everyone will be able to see them
  final bool isPrivate;

  static const String constructor = 'sendResoldGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_name': giftName,
    'owner_id': ownerId?.toJson(),
    'price': price?.toJson(),
    'text': text?.toJson(),
    'is_private': isPrivate,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
