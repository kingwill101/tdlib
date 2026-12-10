import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Loads the state of the TON wallet of the current user; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [Ok]
@immutable
final class LoadTonWalletState extends TdFunction {
  const LoadTonWalletState();

  static const String constructor = 'loadTonWalletState';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
