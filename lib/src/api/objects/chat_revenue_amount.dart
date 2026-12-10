import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about revenue earned from sponsored messages in a
/// chat
@immutable
final class ChatRevenueAmount extends TdObject {
  ChatRevenueAmount({
    required this.cryptocurrency,
    required this.totalAmount,
    required this.balanceAmount,
    required this.availableAmount,
    required this.withdrawalEnabled,
  });

  /// [cryptocurrency] Cryptocurrency in which revenue is calculated
  final String cryptocurrency;

  /// [totalAmount] Total amount of the cryptocurrency earned, in the smallest
  /// units of the cryptocurrency
  final int totalAmount;

  /// [balanceAmount] Amount of the cryptocurrency that isn't withdrawn yet, in
  /// the smallest units of the cryptocurrency
  final int balanceAmount;

  /// [availableAmount] Amount of the cryptocurrency available for withdrawal,
  /// in the smallest units of the cryptocurrency
  final int availableAmount;

  /// [withdrawalEnabled] True, if the cryptocurrency can be withdrawn now or
  /// later
  final bool withdrawalEnabled;

  static const String constructor = 'chatRevenueAmount';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'cryptocurrency': cryptocurrency,
    'total_amount': totalAmount.toString(),
    'balance_amount': balanceAmount.toString(),
    'available_amount': availableAmount.toString(),
    'withdrawal_enabled': withdrawalEnabled,
    '@type': constructor,
  };

  static ChatRevenueAmount? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatRevenueAmount(
      cryptocurrency: (json['cryptocurrency'] as String?) ?? '',
      totalAmount:
          int.tryParse((json['total_amount'] as dynamic)?.toString() ?? '') ??
          0,
      balanceAmount:
          int.tryParse((json['balance_amount'] as dynamic)?.toString() ?? '') ??
          0,
      availableAmount:
          int.tryParse(
            (json['available_amount'] as dynamic)?.toString() ?? '',
          ) ??
          0,
      withdrawalEnabled: (json['withdrawal_enabled'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
