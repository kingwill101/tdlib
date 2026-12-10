import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a session for an on-ramp purchase
@immutable
final class OnRampPaymentSession extends TdObject {
  OnRampPaymentSession({
    required this.sessionId,
    required this.expirationDate,
    required this.url,
  });

  /// [sessionId] Identifier of the session
  final String sessionId;

  /// [expirationDate] Point in time (Unix timestamp) when the session will
  /// expire
  final int expirationDate;

  /// [url] HTTPS URL to be opened in a WebView to complete the purchase
  final String url;

  static const String constructor = 'onRampPaymentSession';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'expiration_date': expirationDate,
    'url': url,
    '@type': constructor,
  };

  static OnRampPaymentSession? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OnRampPaymentSession(
      sessionId: (json['session_id'] as String?) ?? '',
      expirationDate: (json['expiration_date'] as int?) ?? 0,
      url: (json['url'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
