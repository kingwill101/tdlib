import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Invites users to private chats with a bot owned by the current user. Can
/// be called only if userTypeBot.can_be_edited == true. Each invited user
/// will receive a message of the type messageBotInvite, and the bot will be
/// able to send messages to that user. The request succeeds if at least one
/// user was invited
/// Returns [Ok]
@immutable
final class InviteUsersToBot extends TdFunction {
  InviteUsersToBot({required this.botUserId, required this.userIds});

  /// [botUserId] Identifier of the bot
  final int botUserId;

  /// [userIds] Identifiers of the users to invite; 1-10 different users
  final List<int> userIds;

  static const String constructor = 'inviteUsersToBot';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'bot_user_id': botUserId,
    'user_ids': userIds.map((item) => item).toList(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
