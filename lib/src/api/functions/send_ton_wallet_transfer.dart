import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends TON Grams from the user's TON wallet; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [TonWalletTransferResult]
@immutable
final class SendTonWalletTransfer extends TdFunction {
  SendTonWalletTransfer({
    required this.userId,
    required this.address,
    required this.amount,
    required this.comment,
    required this.isCommentEncrypted,
    required this.sendingId,
    required this.regularTransferData,
    required this.gaslessTransferData,
  });

  /// [userId] Identifier of the user who will receive the transfer; pass 0 if
  /// unknown
  final int userId;

  /// [address] Address on the TON blockchain of the transaction peer
  final String address;

  /// [amount] The sent amount, in the smallest units of TON Grams
  final int amount;

  /// [comment] Comment added to the transaction
  final String comment;

  /// [isCommentEncrypted] Pass true if the comment is encrypted and must be
  /// decrypted using the receiver's or sender's private key
  final bool isCommentEncrypted;

  /// [sendingId] Non-persistent identifier, which will be returned in the
  /// messageSendingStatePending object and can be used to match sent messages
  /// and corresponding updateNewMessage updates
  final int sendingId;

  /// [regularTransferData] Serialized data for a regular transfer request. The
  /// minimum allowed transfer amount is
  /// getOption("ton_wallet_transfer_amount_min")
  final String regularTransferData;

  /// [gaslessTransferData] Serialized data for a gasless transfer request; pass
  /// an empty string to force a regular request. The minimum allowed transfer
  /// amount for a gasless transfer is
  /// getOption("ton_wallet_gasless_transfer_amount_min")
  final String gaslessTransferData;

  static const String constructor = 'sendTonWalletTransfer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'address': address,
    'amount': amount,
    'comment': comment,
    'is_comment_encrypted': isCommentEncrypted,
    'sending_id': sendingId,
    'regular_transfer_data': regularTransferData,
    'gasless_transfer_data': gaslessTransferData,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
