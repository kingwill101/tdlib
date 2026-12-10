import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the list of TON wallet transactions of the current user; can be
/// used only if getOption("can_use_ton_wallet")
/// Returns [TonWalletTransactions]
@immutable
final class GetTonWalletTransactions extends TdFunction {
  GetTonWalletTransactions({
    this.direction,
    required this.offset,
    required this.limit,
  });

  /// [direction] Direction of the transactions to receive; pass null to get all
  /// transactions
  final TransactionDirection? direction;

  /// [offset] Offset of the first transaction to return as received from the
  /// previous request; use an empty string to get the first chunk of results
  final String offset;

  /// [limit] The maximum number of transactions to return
  final int limit;

  static const String constructor = 'getTonWalletTransactions';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'direction': direction?.toJson(),
    'offset': offset,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
