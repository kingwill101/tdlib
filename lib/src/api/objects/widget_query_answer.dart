import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains an answer to a widget query
@immutable
final class WidgetQueryAnswer extends TdObject {
  WidgetQueryAnswer({required this.data});

  /// [data] Data returned by the bot
  final String data;

  static const String constructor = 'widgetQueryAnswer';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'data': data,
    '@type': constructor,
  };

  static WidgetQueryAnswer? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetQueryAnswer(data: (json['data'] as String?) ?? '');
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
