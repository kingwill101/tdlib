import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes state of a transaction with a TON wallet
@immutable
sealed class TonWalletTransactionState extends TdObject {
  const TonWalletTransactionState();

  static const String constructor = 'tonWalletTransactionState';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonWalletTransactionStateFailed]
  /// [TonWalletTransactionStateSucceeded]
  static TonWalletTransactionState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonWalletTransactionStateFailed.constructor:
        return TonWalletTransactionStateFailed.fromJson(json);

      case TonWalletTransactionStateSucceeded.constructor:
        return TonWalletTransactionStateSucceeded.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The transaction failed
@immutable
final class TonWalletTransactionStateFailed extends TonWalletTransactionState {
  const TonWalletTransactionStateFailed();

  static const String constructor = 'tonWalletTransactionStateFailed';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonWalletTransactionStateFailed? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonWalletTransactionStateFailed();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The transaction succeeded
@immutable
final class TonWalletTransactionStateSucceeded
    extends TonWalletTransactionState {
  TonWalletTransactionStateSucceeded({required this.txHash});

  /// [txHash] Hash of the transaction
  final String txHash;

  static const String constructor = 'tonWalletTransactionStateSucceeded';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'tx_hash': txHash,
    '@type': constructor,
  };

  static TonWalletTransactionStateSucceeded? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransactionStateSucceeded(
      txHash: (json['tx_hash'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
