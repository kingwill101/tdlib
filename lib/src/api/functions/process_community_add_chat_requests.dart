import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Handles all pending requests to add chats to a community; requires
/// can_edit_chat_list administrator right in the community
/// Returns [Ok]
@immutable
final class ProcessCommunityAddChatRequests extends TdFunction {
  ProcessCommunityAddChatRequests({
    required this.communityId,
    required this.approve,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [approve] Pass true to approve all requests and add the chats to the
  /// community; pass false to decline them
  final bool approve;

  static const String constructor = 'processCommunityAddChatRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'approve': approve,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
