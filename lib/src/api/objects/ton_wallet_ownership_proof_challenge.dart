import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a challenge for TON wallet ownership proof
@immutable
final class TonWalletOwnershipProofChallenge extends TdObject {
  TonWalletOwnershipProofChallenge({
    required this.payload,
    required this.domain,
  });

  /// [payload] Payload of the challenge
  final String payload;

  /// [domain] Domain of the proof requester
  final String domain;

  static const String constructor = 'tonWalletOwnershipProofChallenge';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'payload': payload,
    'domain': domain,
    '@type': constructor,
  };

  static TonWalletOwnershipProofChallenge? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletOwnershipProofChallenge(
      payload: (json['payload'] as String?) ?? '',
      domain: (json['domain'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
