import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents state of gasless transfers for the current user
@immutable
final class TonWalletGaslessTransfersInfo extends TdObject {
  TonWalletGaslessTransfersInfo({
    required this.leftCount,
    required this.resetDate,
    required this.relayerAddress,
  });

  /// [leftCount] Number of remaining gasless transfers. The daily available
  /// number of gasless transfers is available as
  /// getOption("ton_wallet_gasless_transfer_daily_count_max")
  final int leftCount;

  /// [resetDate] Point in time (Unix timestamp) when the number of remaining
  /// transfers will be reset; 0 if never
  final int resetDate;

  /// [relayerAddress] Address of the relayer for gasless transfers; may be
  /// empty if unavailable
  final String relayerAddress;

  static const String constructor = 'tonWalletGaslessTransfersInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'left_count': leftCount,
    'reset_date': resetDate,
    'relayer_address': relayerAddress,
    '@type': constructor,
  };

  static TonWalletGaslessTransfersInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletGaslessTransfersInfo(
      leftCount: (json['left_count'] as int?) ?? 0,
      resetDate: (json['reset_date'] as int?) ?? 0,
      relayerAddress: (json['relayer_address'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
