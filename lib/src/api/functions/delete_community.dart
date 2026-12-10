import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes a community; requires owner privileges
/// Returns [Ok]
@immutable
final class DeleteCommunity extends TdFunction {
  DeleteCommunity({required this.communityId});

  /// [communityId] Identifier of the community
  final int communityId;

  static const String constructor = 'deleteCommunity';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
