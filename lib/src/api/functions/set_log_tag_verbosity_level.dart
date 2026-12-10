import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sets the verbosity level for a specified TDLib internal log tag. Can be
/// called synchronously
/// Returns [Ok]
@immutable
final class SetLogTagVerbosityLevel extends TdFunction {
  SetLogTagVerbosityLevel({required this.tag, required this.newVerbosityLevel});

  /// [tag] Logging tag for which to change the verbosity level
  final String tag;

  /// [newVerbosityLevel] New verbosity level; 1-1024
  final int newVerbosityLevel;

  static const String constructor = 'setLogTagVerbosityLevel';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'tag': tag,
    'new_verbosity_level': newVerbosityLevel,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
