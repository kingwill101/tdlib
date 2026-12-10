import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns information needed to deposit an upgraded gift from the TON wallet
/// of the current user to a Telegram account. Use sendTonWalletTransaction to
/// complete the transfer of the gift. The gift will be received by the new
/// owner with a message about the gift after the transfer is confirmed on the
/// blockchain
/// Returns [UpgradedGiftDepositInfo]
@immutable
final class GetUpgradedGiftDepositInfo extends TdFunction {
  GetUpgradedGiftDepositInfo({
    this.ownerId,
    required this.name,
    required this.hideSender,
  });

  /// [ownerId] Identifier of the user or the channel chat that will receive the
  /// gift
  final MessageSender? ownerId;

  /// [name] Unique name of the upgraded gift
  final String name;

  /// [hideSender] Pass true to hide the sender of the gift in the message
  /// received by the new owner
  final bool hideSender;

  static const String constructor = 'getUpgradedGiftDepositInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'owner_id': ownerId?.toJson(),
    'name': name,
    'hide_sender': hideSender,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
