import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes notification settings of a community
/// Returns [Ok]
@immutable
final class SetCommunityNotificationSettings extends TdFunction {
  SetCommunityNotificationSettings({
    required this.communityId,
    this.notificationSettings,
  });

  /// [communityId] Identifier of the community
  final int communityId;

  /// [notificationSettings] New notification settings for the community
  final ChatNotificationSettings? notificationSettings;

  static const String constructor = 'setCommunityNotificationSettings';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    'notification_settings': notificationSettings?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
