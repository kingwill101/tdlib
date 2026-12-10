import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes an internal message that must be sent from the TON wallet of the
/// current user. The message must be signed and sent without any changes
@immutable
final class TonWalletMessage extends TdObject {
  TonWalletMessage({
    required this.destinationAddress,
    required this.gramAmount,
    required this.sendMode,
    required this.body,
    this.initialState,
  });

  /// [destinationAddress] Address on the TON blockchain to which the message
  /// must be sent
  final String destinationAddress;

  /// [gramAmount] The amount that must be attached to the message, in the
  /// smallest units of TON Grams; already includes all the required amounts
  final int gramAmount;

  /// [sendMode] Send mode of the message
  final int sendMode;

  /// [body] Body of the message
  final String body;

  /// [initialState] Initial state of the smart contract that must be deployed
  /// with the message; may be null if none
  final TonSmartContractInitialState? initialState;

  static const String constructor = 'tonWalletMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'destination_address': destinationAddress,
    'gram_amount': gramAmount.toString(),
    'send_mode': sendMode,
    'body': body,
    'initial_state': initialState?.toJson(),
    '@type': constructor,
  };

  static TonWalletMessage? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletMessage(
      destinationAddress: (json['destination_address'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      sendMode: (json['send_mode'] as int?) ?? 0,
      body: (json['body'] as String?) ?? '',
      initialState: TonSmartContractInitialState.fromJson(
        tdMapFromJson(json['initial_state']),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
