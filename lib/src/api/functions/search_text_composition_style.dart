import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Searches for a custom text composition style by its name
/// Returns [TextCompositionStyle]
@immutable
final class SearchTextCompositionStyle extends TdFunction {
  SearchTextCompositionStyle({required this.name});

  /// [name] Name of the style
  final String name;

  static const String constructor = 'searchTextCompositionStyle';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'name': name,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
