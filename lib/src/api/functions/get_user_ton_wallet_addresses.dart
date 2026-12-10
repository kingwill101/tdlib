import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns TON wallet addresses of the specified users; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [UserTonWalletAddresses]
@immutable
final class GetUserTonWalletAddresses extends TdFunction {
  GetUserTonWalletAddresses({required this.userIds});

  /// [userIds] Identifiers of the users whose wallet addresses have to be
  /// returned. If a user has no TON wallet, it will be skipped in the result
  final List<int> userIds;

  static const String constructor = 'getUserTonWalletAddresses';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_ids': userIds.map((item) => item).toList(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
