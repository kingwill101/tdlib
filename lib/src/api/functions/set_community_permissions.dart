import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes permissions of regular members in the given community; requires
/// can_ban_members administrator right in the community
/// Returns [Ok]
@immutable
final class SetCommunityPermissions extends TdFunction {
  SetCommunityPermissions({required this.communityId, this.permissions});

  /// [communityId] Identifier of the community
  final int communityId;

  /// [permissions] New permissions of the community
  final CommunityPermissions? permissions;

  static const String constructor = 'setCommunityPermissions';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'permissions': permissions?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
