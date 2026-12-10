import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Edits public data of a shared widget created by the bot; for bots only
/// Returns [Ok]
@immutable
final class EditWidgetData extends TdFunction {
  EditWidgetData({
    required this.widgetId,
    required this.publicData,
    required this.cacheTime,
  });

  /// [widgetId] Identifier of the shared widget
  final int widgetId;

  /// [publicData] New public data of the widget
  final String publicData;

  /// [cacheTime] Time during which the public data can be cached, in seconds;
  /// 5-3600. Pass 0 to keep the current value, which is 30 by default
  final int cacheTime;

  static const String constructor = 'editWidgetData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'widget_id': widgetId,
    'public_data': publicData,
    'cache_time': cacheTime,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
