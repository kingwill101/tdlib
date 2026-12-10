import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Creates a TON Connect session; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [TonConnectSession]
@immutable
final class CreateTonConnectSession extends TdFunction {
  CreateTonConnectSession({
    required this.dappClientId,
    required this.manifestUrl,
  });

  /// [dappClientId] Hex-encoded public X25519 key of the dApp
  final String dappClientId;

  /// [manifestUrl] URL of the manifest of the dApp
  final String manifestUrl;

  static const String constructor = 'createTonConnectSession';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'dapp_client_id': dappClientId,
    'manifest_url': manifestUrl,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
