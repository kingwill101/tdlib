import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Declines an on-chain gift purchase offer received by the current user. The
/// offer is declined and the buyer is refunded only after the offer is
/// canceled on the TON blockchain
/// Returns [Ok]
@immutable
final class DeclineGiftOnChainPurchaseOffer extends TdFunction {
  DeclineGiftOnChainPurchaseOffer({required this.messageId});

  /// [messageId] Identifier of the message
  /// messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  final int messageId;

  static const String constructor = 'declineGiftOnChainPurchaseOffer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'message_id': messageId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
