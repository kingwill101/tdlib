import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a transaction with the TON wallet of the current user
@immutable
final class TonWalletTransaction extends TdObject {
  TonWalletTransaction({
    required this.id,
    required this.peerAddress,
    required this.peerUserId,
    required this.peerDomain,
    required this.date,
    required this.feeAmount,
    required this.isSuspectedSpam,
    this.state,
    this.type,
  });

  /// [id] Unique identifier of the transaction
  final String id;

  /// [peerAddress] Address on the TON blockchain of the transaction peer; may
  /// be empty if the transaction isn't a wallet transfer
  final String peerAddress;

  /// [peerUserId] Identifier of the other user who participated in the
  /// transaction; 0 if unknown
  final int peerUserId;

  /// [peerDomain] Identifier of the domain assigned to the peer address; may be
  /// empty if none
  final String peerDomain;

  /// [date] Point in time (Unix timestamp) when the transaction was completed
  final int date;

  /// [feeAmount] The fee amount paid for the transaction, in the smallest units
  /// of TON Grams
  final int feeAmount;

  /// [isSuspectedSpam] True, if the transaction is suspected to be spam
  final bool isSuspectedSpam;

  /// [state] State of the transaction
  final TonWalletTransactionState? state;

  /// [type] Type of the transaction
  final TonWalletTransactionType? type;

  static const String constructor = 'tonWalletTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'peer_address': peerAddress,
    'peer_user_id': peerUserId,
    'peer_domain': peerDomain,
    'date': date,
    'fee_amount': feeAmount.toString(),
    'is_suspected_spam': isSuspectedSpam,
    'state': state?.toJson(),
    'type': type?.toJson(),
    '@type': constructor,
  };

  static TonWalletTransaction? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletTransaction(
      id: (json['id'] as String?) ?? '',
      peerAddress: (json['peer_address'] as String?) ?? '',
      peerUserId: (json['peer_user_id'] as int?) ?? 0,
      peerDomain: (json['peer_domain'] as String?) ?? '',
      date: (json['date'] as int?) ?? 0,
      feeAmount:
          int.tryParse((json['fee_amount'] as dynamic)?.toString() ?? '') ?? 0,
      isSuspectedSpam: (json['is_suspected_spam'] as bool?) ?? false,
      state: TonWalletTransactionState.fromJson(tdMapFromJson(json['state'])),
      type: TonWalletTransactionType.fromJson(tdMapFromJson(json['type'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
