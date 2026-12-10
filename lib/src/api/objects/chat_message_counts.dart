import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains approximate numbers of messages in a chat
@immutable
final class ChatMessageCounts extends TdObject {
  ChatMessageCounts({required this.counts});

  /// [counts] Approximate number of messages for each of the requested filters
  /// in the same order; -1 for the numbers of messages, which are unknown
  /// locally, if only local data was requested
  final List<int> counts;

  static const String constructor = 'chatMessageCounts';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'counts': counts.map((item) => item).toList(),
    '@type': constructor,
  };

  static ChatMessageCounts? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return ChatMessageCounts(
      counts: List<int>.from(
        tdListFromJson(
          json['counts'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
