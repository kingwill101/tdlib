import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the photo of a community; requires can_change_info administrator
/// right in the community
/// Returns [Ok]
@immutable
final class SetCommunityPhoto extends TdFunction {
  SetCommunityPhoto({required this.communityId, this.photo});

  /// [communityId] Identifier of the community
  final int communityId;

  /// [photo] New community photo; pass null to delete the community photo
  final InputChatPhoto? photo;

  static const String constructor = 'setCommunityPhoto';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'photo': photo?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
