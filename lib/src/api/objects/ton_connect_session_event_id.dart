import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents identifier of an event in a TON Connect session
@immutable
final class TonConnectSessionEventId extends TdObject {
  TonConnectSessionEventId({required this.eventId});

  /// [eventId] The event identifier
  final int eventId;

  static const String constructor = 'tonConnectSessionEventId';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'event_id': eventId.toString(),
    '@type': constructor,
  };

  static TonConnectSessionEventId? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectSessionEventId(
      eventId:
          int.tryParse((json['event_id'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
