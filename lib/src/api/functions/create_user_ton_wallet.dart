import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Creates a TON wallet for the specified regular user; can be used only if
/// getOption("can_use_ton_wallet"). The current user must have a positive TON
/// wallet balance
/// Returns [UserTonWalletAddress]
@immutable
final class CreateUserTonWallet extends TdFunction {
  CreateUserTonWallet({required this.userId});

  /// [userId] Identifier of the user
  final int userId;

  static const String constructor = 'createUserTonWallet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
