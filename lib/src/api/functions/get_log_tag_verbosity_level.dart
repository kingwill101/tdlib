import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the current verbosity level for a specified TDLib internal log
/// tag. Can be called synchronously
/// Returns [LogVerbosityLevel]
@immutable
final class GetLogTagVerbosityLevel extends TdFunction {
  GetLogTagVerbosityLevel({required this.tag});

  /// [tag] Logging tag for which to change the verbosity level
  final String tag;

  static const String constructor = 'getLogTagVerbosityLevel';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'tag': tag,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
