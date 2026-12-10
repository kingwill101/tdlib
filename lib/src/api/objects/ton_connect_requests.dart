import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a session with its pending TON Connect requests
@immutable
final class TonConnectRequests extends TdObject {
  TonConnectRequests({this.session, required this.requests});

  /// [session] The session
  final TonConnectSession? session;

  /// [requests] The requests
  final List<TonConnectRequest> requests;

  static const String constructor = 'tonConnectRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session': session?.toJson(),
    'requests': requests.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static TonConnectRequests? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectRequests(
      session: TonConnectSession.fromJson(tdMapFromJson(json['session'])),
      requests: List<TonConnectRequest>.from(
        tdListFromJson(json['requests'])
            .map((item) => TonConnectRequest.fromJson(tdMapFromJson(item)))
            .whereType<TonConnectRequest>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
