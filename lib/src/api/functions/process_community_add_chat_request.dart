import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Handles a pending request to add a chat to a community; requires
/// can_edit_chat_list administrator right in the community
/// Returns [Ok]
@immutable
final class ProcessCommunityAddChatRequest extends TdFunction {
  ProcessCommunityAddChatRequest({
    required this.communityId,
    required this.chatId,
    required this.approve,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [chatId] Identifier of the chat from the request
  final int chatId;

  /// [approve] Pass true to approve the request and add the chat to the
  /// community; pass false to decline it. If the community already has the
  /// maximum number of chats, then approval fails with the error
  /// "COMMUNITY_PEERS_TOO_MUCH"
  final bool approve;

  static const String constructor = 'processCommunityAddChatRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'chat_id': chatId,
    'approve': approve,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
