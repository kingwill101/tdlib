import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns available options for creating a Telegram Premium giveaway or
/// manual distribution of Telegram Premium among chat members
/// Returns [PremiumGiveawayPaymentOptions]
@immutable
final class GetPremiumGiveawayPaymentOptions extends TdFunction {
  GetPremiumGiveawayPaymentOptions({required this.boostedChatId});

  /// [boostedChatId] Identifier of the supergroup or channel chat that will be
  /// automatically boosted by receivers of the gift codes and that is
  /// administered by the user
  final int boostedChatId;

  static const String constructor = 'getPremiumGiveawayPaymentOptions';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'boosted_chat_id': boostedChatId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
