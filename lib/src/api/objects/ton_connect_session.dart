import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a TON Connect session. See
/// https://github.com/ton-blockchain/ton-connect/tree/main/spec for full TON
/// Connect protocol documentation
@immutable
final class TonConnectSession extends TdObject {
  TonConnectSession({
    required this.id,
    required this.dappClientId,
    required this.walletClientId,
    required this.creationDate,
    this.manifest,
    required this.nonce,
    this.state,
  });

  /// [id] Unique identifier of the session
  final int id;

  /// [dappClientId] Hex-encoded public X25519 key of the dApp
  final String dappClientId;

  /// [walletClientId] Hex-encoded public X25519 key of the current user's
  /// application; may be empty if none
  final String walletClientId;

  /// [creationDate] Point in time (Unix timestamp) when the session was created
  final int creationDate;

  /// [manifest] Manifest of the dApp
  final TonConnectManifest? manifest;

  /// [nonce] Nonce used for the session
  final String nonce;

  /// [state] Session state
  final TonConnectSessionState? state;

  static const String constructor = 'tonConnectSession';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id.toString(),
    'dapp_client_id': dappClientId,
    'wallet_client_id': walletClientId,
    'creation_date': creationDate,
    'manifest': manifest?.toJson(),
    'nonce': nonce,
    'state': state?.toJson(),
    '@type': constructor,
  };

  static TonConnectSession? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectSession(
      id: int.tryParse((json['id'] as dynamic)?.toString() ?? '') ?? 0,
      dappClientId: (json['dapp_client_id'] as String?) ?? '',
      walletClientId: (json['wallet_client_id'] as String?) ?? '',
      creationDate: (json['creation_date'] as int?) ?? 0,
      manifest: TonConnectManifest.fromJson(tdMapFromJson(json['manifest'])),
      nonce: (json['nonce'] as String?) ?? '',
      state: TonConnectSessionState.fromJson(tdMapFromJson(json['state'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
