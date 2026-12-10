import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns pending requests with a dApp through TON Connect
/// Returns [TonConnectRequests]
@immutable
final class GetTonConnectDAppPendingRequests extends TdFunction {
  GetTonConnectDAppPendingRequests({required this.dappClientId});

  /// [dappClientId] Hex-encoded public X25519 key of the dApp
  final String dappClientId;

  static const String constructor = 'getTonConnectDAppPendingRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'dapp_client_id': dappClientId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
