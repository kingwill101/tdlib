import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of text parts
@immutable
final class TextRanges extends TdObject {
  TextRanges({required this.ranges});

  /// [ranges] List of text parts
  final List<TextRange> ranges;

  static const String constructor = 'textRanges';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'ranges': ranges.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static TextRanges? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TextRanges(
      ranges: List<TextRange>.from(
        tdListFromJson(json['ranges'])
            .map((item) => TextRange.fromJson(tdMapFromJson(item)))
            .whereType<TextRange>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
