import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a TON wallet transaction by its msg_hash; returns an error if the
/// transaction isn't finalized yet
/// Returns [TonWalletTransaction]
@immutable
final class GetTonWalletTransactionByMsgHash extends TdFunction {
  GetTonWalletTransactionByMsgHash({required this.msgHash});

  /// [msgHash] Value of msg_hash of the transaction
  final String msgHash;

  static const String constructor = 'getTonWalletTransactionByMsgHash';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'msg_hash': msgHash,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
