import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sets the result of a widget query; for bots only
/// Returns [Ok]
@immutable
final class AnswerWidgetQuery extends TdFunction {
  AnswerWidgetQuery({required this.widgetQueryId, required this.data});

  /// [widgetQueryId] Identifier of the widget query
  final int widgetQueryId;

  /// [data] Data to be returned to the widget
  final String data;

  static const String constructor = 'answerWidgetQuery';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'widget_query_id': widgetQueryId,
    'data': data,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
