import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of requests to add chats to a community
@immutable
final class CommunityAddChatRequests extends TdObject {
  CommunityAddChatRequests({
    required this.totalCount,
    required this.requests,
    required this.nextOffset,
  });

  /// [totalCount] Approximate total number of requests found
  final int totalCount;

  /// [requests] List of the requests
  final List<CommunityAddChatRequest> requests;

  /// [nextOffset] The offset for the next getCommunityAddChatRequests request.
  /// If empty, then there are no more results
  final String nextOffset;

  static const String constructor = 'communityAddChatRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'total_count': totalCount,
    'requests': requests.map((item) => item.toJson()).toList(),
    'next_offset': nextOffset,
    '@type': constructor,
  };

  static CommunityAddChatRequests? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityAddChatRequests(
      totalCount: (json['total_count'] as int?) ?? 0,
      requests: List<CommunityAddChatRequest>.from(
        tdListFromJson(json['requests'])
            .map(
              (item) => CommunityAddChatRequest.fromJson(tdMapFromJson(item)),
            )
            .whereType<CommunityAddChatRequest>(),
      ),
      nextOffset: (json['next_offset'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
