import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns active TON Connect sessions; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [TonConnectSessions]
@immutable
final class GetTonConnectSessions extends TdFunction {
  const GetTonConnectSessions();

  static const String constructor = 'getTonConnectSessions';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
