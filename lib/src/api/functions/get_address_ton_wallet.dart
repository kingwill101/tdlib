import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns information about a TON wallet with the given address; can be used
/// only if getOption("can_use_ton_wallet")
/// Returns [UserTonWalletAddress]
@immutable
final class GetAddressTonWallet extends TdFunction {
  GetAddressTonWallet({required this.address});

  /// [address] Address on the TON blockchain
  final String address;

  static const String constructor = 'getAddressTonWallet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'address': address,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
