import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns pending requests to add chats to a community. Administrators of
/// the community with can_edit_chat_list administrator right receive all
/// requests; other users receive only requests sent by them
/// Returns [CommunityAddChatRequests]
@immutable
final class GetCommunityAddChatRequests extends TdFunction {
  GetCommunityAddChatRequests({
    required this.communityId,
    required this.offset,
    required this.limit,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [offset] Offset of the first entry to return as received from the previous
  /// request; use an empty string to get the first chunk of results
  final String offset;

  /// [limit] The maximum number of requests to return
  final int limit;

  static const String constructor = 'getCommunityAddChatRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'offset': offset,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
