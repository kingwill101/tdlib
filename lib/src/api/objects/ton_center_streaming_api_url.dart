import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains an HTTP URL for the TON Center Streaming API
@immutable
final class TonCenterStreamingApiUrl extends TdObject {
  TonCenterStreamingApiUrl({required this.url, required this.expiresIn});

  /// [url] The URL
  final String url;

  /// [expiresIn] Time after which the URL expires
  final int expiresIn;

  static const String constructor = 'tonCenterStreamingApiUrl';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'url': url,
    'expires_in': expiresIn,
    '@type': constructor,
  };

  static TonCenterStreamingApiUrl? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonCenterStreamingApiUrl(
      url: (json['url'] as String?) ?? '',
      expiresIn: (json['expires_in'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
