import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a TON Connect challenge
@immutable
final class TonConnectChallenge extends TdObject {
  TonConnectChallenge({required this.challenge, required this.eventId});

  /// [challenge] 104-byte challenge
  final String challenge;

  /// [eventId] Unique identifier of the first outgoing event
  final int eventId;

  static const String constructor = 'tonConnectChallenge';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'challenge': challenge,
    'event_id': eventId.toString(),
    '@type': constructor,
  };

  static TonConnectChallenge? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectChallenge(
      challenge: (json['challenge'] as String?) ?? '',
      eventId:
          int.tryParse((json['event_id'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
