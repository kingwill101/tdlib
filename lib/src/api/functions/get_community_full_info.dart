import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns full information about a community
/// Returns [CommunityFullInfo]
@immutable
final class GetCommunityFullInfo extends TdFunction {
  GetCommunityFullInfo({required this.communityId});

  /// [communityId] Community identifier
  final int communityId;

  static const String constructor = 'getCommunityFullInfo';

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
