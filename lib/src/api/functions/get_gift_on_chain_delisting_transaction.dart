import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a transaction that must be sent from the TON wallet of the current
/// user to cancel the on-chain sale of an upgraded gift for which
/// giftResaleParameters.can_be_managed is true; can be used only if
/// getOption("can_use_ton_wallet"). The sale is canceled only after the
/// transaction is executed on the TON blockchain. Then, the gift will be in
/// the TON wallet of the current user
/// Returns [GiftOnChainSaleTransaction]
@immutable
final class GetGiftOnChainDelistingTransaction extends TdFunction {
  GetGiftOnChainDelistingTransaction({required this.giftName});

  /// [giftName] Name of the upgraded gift
  final String giftName;

  static const String constructor = 'getGiftOnChainDelistingTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'gift_name': giftName,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
