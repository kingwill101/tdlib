import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of communities
@immutable
final class Communities extends TdObject {
  Communities({required this.communityIds});

  /// [communityIds] List of community identifiers
  final List<int> communityIds;

  static const String constructor = 'communities';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_ids': communityIds.map((item) => item).toList(),
    '@type': constructor,
  };

  static Communities? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return Communities(
      communityIds: List<int>.from(
        tdListFromJson(
          json['community_ids'],
        ).map((item) => int.tryParse((item as dynamic)?.toString() ?? '') ?? 0),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
