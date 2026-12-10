import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a data item to share with a dApp
@immutable
sealed class TonConnectConnectItem extends TdObject {
  const TonConnectConnectItem();

  static const String constructor = 'tonConnectConnectItem';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonConnectConnectItemAddress]
  /// [TonConnectConnectItemProof]
  static TonConnectConnectItem? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonConnectConnectItemAddress.constructor:
        return TonConnectConnectItemAddress.fromJson(json);

      case TonConnectConnectItemProof.constructor:
        return TonConnectConnectItemProof.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Address of the wallet
@immutable
final class TonConnectConnectItemAddress extends TonConnectConnectItem {
  TonConnectConnectItemAddress({required this.network});

  /// [network] Stringified TON network global_id (e.g., "-239" for mainnet);
  /// may be empty
  final String network;

  static const String constructor = 'tonConnectConnectItemAddress';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'network': network,
    '@type': constructor,
  };

  static TonConnectConnectItemAddress? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectConnectItemAddress(
      network: (json['network'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Proof of the wallet ownership
@immutable
final class TonConnectConnectItemProof extends TonConnectConnectItem {
  TonConnectConnectItemProof({required this.payload});

  /// [payload] Payload to be used for the proof (e.g., nonce + expiration
  /// timestamp)
  final String payload;

  static const String constructor = 'tonConnectConnectItemProof';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'payload': payload,
    '@type': constructor,
  };

  static TonConnectConnectItemProof? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectConnectItemProof(
      payload: (json['payload'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
