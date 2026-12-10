import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of TON Connect sessions
@immutable
final class TonConnectSessions extends TdObject {
  TonConnectSessions({required this.sessions});

  /// [sessions] The list of sessions
  final List<TonConnectSession> sessions;

  static const String constructor = 'tonConnectSessions';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'sessions': sessions.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static TonConnectSessions? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectSessions(
      sessions: List<TonConnectSession>.from(
        tdListFromJson(json['sessions'])
            .map((item) => TonConnectSession.fromJson(tdMapFromJson(item)))
            .whereType<TonConnectSession>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
