import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains public data of a widget
@immutable
final class WidgetPublicData extends TdObject {
  WidgetPublicData({required this.data, required this.pollPeriod});

  /// [data] Public data of the widget
  final String data;

  /// [pollPeriod] The number of seconds after which the public data can be
  /// polled again
  final int pollPeriod;

  static const String constructor = 'widgetPublicData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'data': data,
    'poll_period': pollPeriod,
    '@type': constructor,
  };

  static WidgetPublicData? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetPublicData(
      data: (json['data'] as String?) ?? '',
      pollPeriod: (json['poll_period'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
