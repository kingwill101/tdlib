import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the list of communities joined by the current user
/// Returns [Communities]
@immutable
final class GetJoinedCommunities extends TdFunction {
  const GetJoinedCommunities();

  static const String constructor = 'getJoinedCommunities';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
