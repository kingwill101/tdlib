import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sets wallet_client_id for a pending TON Connect session. Then,
/// sendTonConnectSessionConnectResult must be used to accept or reject the
/// session. If the session was created for an OAuth request, then
/// acceptOauthRequest must be used instead
/// Returns [TonConnectChallenge]
@immutable
final class SetTonConnectSessionWalletClientId extends TdFunction {
  SetTonConnectSessionWalletClientId({
    required this.sessionId,
    required this.walletClientId,
  });

  /// [sessionId] Unique identifier of the session
  final int sessionId;

  /// [walletClientId] Hex-encoded public X25519 key of the current user's
  /// application calculated from the TON wallet private key and session
  /// parameters
  final String walletClientId;

  static const String constructor = 'setTonConnectSessionWalletClientId';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'wallet_client_id': walletClientId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
