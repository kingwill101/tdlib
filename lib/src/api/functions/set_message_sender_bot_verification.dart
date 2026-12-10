import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the verification status of a user or a chat by an owned bot
/// Returns [Ok]
@immutable
final class SetMessageSenderBotVerification extends TdFunction {
  SetMessageSenderBotVerification({
    required this.botUserId,
    this.verifiedId,
    this.customDescription,
  });

  /// [botUserId] Identifier of the owned bot that will verify the user or the
  /// chat
  final int botUserId;

  /// [verifiedId] Identifier of the user or the supergroup or channel chat that
  /// will be verified by the bot
  final MessageSender? verifiedId;

  /// [customDescription] Custom description of the verification reason;
  /// 0-getOption("bot_verification_custom_description_length_max") characters.
  /// Only TextUrl entities are supported. If empty, then "was verified by
  /// organization "organization_name"" will be used as the description. Can be
  /// specified only if the bot is allowed to provide a custom description
  final FormattedText? customDescription;

  static const String constructor = 'setMessageSenderBotVerification';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    'verified_id': verifiedId?.toJson(),
    'custom_description': customDescription?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
