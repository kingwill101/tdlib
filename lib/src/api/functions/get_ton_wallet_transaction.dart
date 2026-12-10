import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a TON wallet transaction by its identifier
/// Returns [TonWalletTransaction]
@immutable
final class GetTonWalletTransaction extends TdFunction {
  GetTonWalletTransaction({required this.transactionId});

  /// [transactionId] Identifier of the transaction
  final String transactionId;

  static const String constructor = 'getTonWalletTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'transaction_id': transactionId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
