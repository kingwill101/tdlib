import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a list of supergroup and channel chats owned by the current user
/// that can be added to a community
/// Returns [Chats]
@immutable
final class GetSuitableCommunityChats extends TdFunction {
  const GetSuitableCommunityChats();

  static const String constructor = 'getSuitableCommunityChats';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
