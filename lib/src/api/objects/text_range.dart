import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a part of a text
@immutable
final class TextRange extends TdObject {
  TextRange({required this.offset, required this.length});

  /// [offset] Offset of the part, in UTF-16 code units
  final int offset;

  /// [length] Length of the part, in UTF-16 code units
  final int length;

  static const String constructor = 'textRange';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'offset': offset,
    'length': length,
    '@type': constructor,
  };

  static TextRange? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TextRange(
      offset: (json['offset'] as int?) ?? 0,
      length: (json['length'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
