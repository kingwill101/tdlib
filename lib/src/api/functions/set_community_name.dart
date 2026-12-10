import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the name of the given community; requires can_change_info
/// administrator right in the community
/// Returns [Ok]
@immutable
final class SetCommunityName extends TdFunction {
  SetCommunityName({required this.communityId, required this.name});

  /// [communityId] Identifier of the community
  final int communityId;

  /// [name] New name of the community
  final String name;

  static const String constructor = 'setCommunityName';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'name': name,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
