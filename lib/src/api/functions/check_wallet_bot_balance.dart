import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns information about the balance of the current user in the bot
/// https://t.me/walt; can be used only if getOption("can_use_ton_wallet")
/// Returns [WalletBotBalance]
@immutable
final class CheckWalletBotBalance extends TdFunction {
  const CheckWalletBotBalance();

  static const String constructor = 'checkWalletBotBalance';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
