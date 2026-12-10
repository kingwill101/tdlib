import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about pending join requests for a chat
@immutable
final class ChatJoinRequestsInfo extends TdObject {
  ChatJoinRequestsInfo({required this.totalCount, required this.userIds});

  /// [totalCount] Total number of pending join requests
  final int totalCount;

  /// [userIds] Identifiers of at most 3 users who sent the newest pending join
  /// requests
  final List<int> userIds;

  static const String constructor = 'chatJoinRequestsInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'total_count': totalCount,
    'user_ids': userIds.map((item) => item).toList(),
    '@type': constructor,
  };

  static ChatJoinRequestsInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatJoinRequestsInfo(
      totalCount: (json['total_count'] as int?) ?? 0,
      userIds: List<int>.from(
        tdListFromJson(
          json['user_ids'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
