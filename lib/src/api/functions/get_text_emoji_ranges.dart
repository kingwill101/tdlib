import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns positions of all emoji found in the text in order of their
/// appearance. Can be called synchronously
/// Returns [TextRanges]
@immutable
final class GetTextEmojiRanges extends TdFunction {
  GetTextEmojiRanges({required this.text});

  /// [text] The text in which to look for emoji
  final String text;

  static const String constructor = 'getTextEmojiRanges';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
