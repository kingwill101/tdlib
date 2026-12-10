import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains identifier of a community
@immutable
final class CommunityId extends TdObject {
  CommunityId({required this.id});

  /// [id] Community identifier
  final int id;

  static const String constructor = 'communityId';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    '@type': constructor,
  };

  static CommunityId? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return CommunityId(id: (json['id'] as int?) ?? 0);
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
