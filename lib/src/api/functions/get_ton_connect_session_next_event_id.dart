import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the next event identifier for the given TON Connect session
/// Returns [TonConnectSessionEventId]
@immutable
final class GetTonConnectSessionNextEventId extends TdFunction {
  GetTonConnectSessionNextEventId({required this.sessionId});

  /// [sessionId] Unique identifier of the TON Connect session
  final int sessionId;

  static const String constructor = 'getTonConnectSessionNextEventId';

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
