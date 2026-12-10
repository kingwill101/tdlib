import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Refunds a previously made payment in Telegram Stars; for bots only
/// Returns [Ok]
@immutable
final class RefundStarPayment extends TdFunction {
  RefundStarPayment({
    required this.userId,
    required this.telegramPaymentChargeId,
  });

  /// [userId] Identifier of the user who made the payment
  final int userId;

  /// [telegramPaymentChargeId] Telegram payment identifier
  final String telegramPaymentChargeId;

  static const String constructor = 'refundStarPayment';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'telegram_payment_charge_id': telegramPaymentChargeId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
