import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes whether all chats of a community are collapsed into one entry in
/// the chat list. If the chats are expanded, then the community is removed
/// from all chat folders
/// Returns [Ok]
@immutable
final class ToggleCommunityAreChatsCollapsed extends TdFunction {
  ToggleCommunityAreChatsCollapsed({
    required this.communityId,
    required this.areChatsCollapsed,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [areChatsCollapsed] Pass true to collapse all chats of the community into
  /// one entry in the chat list
  final bool areChatsCollapsed;

  static const String constructor = 'toggleCommunityAreChatsCollapsed';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'are_chats_collapsed': areChatsCollapsed,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
