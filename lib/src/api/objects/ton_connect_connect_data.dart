import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains data required to give access to the TON wallet of the current
/// user in acceptOauthRequest
@immutable
final class TonConnectConnectData extends TdObject {
  TonConnectConnectData({
    required this.sessionId,
    required this.challengeAnswer,
    required this.body,
    this.proof,
  });

  /// [sessionId] Unique identifier of the session
  final int sessionId;

  /// [challengeAnswer] Answer to the challenge received from
  /// setTonConnectSessionWalletClientId
  final String challengeAnswer;

  /// [body] Body of the result of the connection request as in
  /// sendTonConnectSessionConnectResult
  final String body;

  /// [proof] Proof of the TON wallet ownership for the payload
  /// oauthLinkInfo.ton_proof_payload
  final TonWalletOwnershipProof? proof;

  static const String constructor = 'tonConnectConnectData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId.toString(),
    'challenge_answer': challengeAnswer,
    'body': body,
    'proof': proof?.toJson(),
    '@type': constructor,
  };

  static TonConnectConnectData? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectConnectData(
      sessionId:
          int.tryParse((json['session_id'] as dynamic)?.toString() ?? '') ?? 0,
      challengeAnswer: (json['challenge_answer'] as String?) ?? '',
      body: (json['body'] as String?) ?? '',
      proof: TonWalletOwnershipProof.fromJson(tdMapFromJson(json['proof'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
