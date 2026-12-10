import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns pending requests in a TON Connect session
/// Returns [TonConnectRequests]
@immutable
final class GetTonConnectSessionPendingRequests extends TdFunction {
  GetTonConnectSessionPendingRequests({required this.sessionId});

  /// [sessionId] Unique identifier of the session
  final int sessionId;

  static const String constructor = 'getTonConnectSessionPendingRequests';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
