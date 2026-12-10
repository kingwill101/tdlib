import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Converts a JsonValue object to the corresponding JSON-serialized string.
/// Can be called synchronously
/// Returns [Text]
@immutable
final class GetJsonString extends TdFunction {
  GetJsonString({this.jsonValue});

  /// [jsonValue] The JsonValue object
  final JsonValue? jsonValue;

  static const String constructor = 'getJsonString';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'json_value': jsonValue?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
