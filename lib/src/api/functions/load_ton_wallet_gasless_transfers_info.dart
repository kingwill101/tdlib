import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Loads or reloads the current state of gasless transfers for the current
/// user; can be used only if getOption("can_use_ton_wallet")
/// Returns [Ok]
@immutable
final class LoadTonWalletGaslessTransfersInfo extends TdFunction {
  const LoadTonWalletGaslessTransfersInfo();

  static const String constructor = 'loadTonWalletGaslessTransfersInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
