import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a type of request to the TON Center API
@immutable
sealed class TonCenterApiRequestType extends TdObject {
  const TonCenterApiRequestType();

  static const String constructor = 'tonCenterApiRequestType';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonCenterApiRequestTypeGet]
  /// [TonCenterApiRequestTypePost]
  static TonCenterApiRequestType? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonCenterApiRequestTypeGet.constructor:
        return TonCenterApiRequestTypeGet.fromJson(json);

      case TonCenterApiRequestTypePost.constructor:
        return TonCenterApiRequestTypePost.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A GET request
@immutable
final class TonCenterApiRequestTypeGet extends TonCenterApiRequestType {
  TonCenterApiRequestTypeGet({required this.query});

  /// [query] URL-encoded query of the request
  final String query;

  static const String constructor = 'tonCenterApiRequestTypeGet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'query': query,
    '@type': constructor,
  };

  static TonCenterApiRequestTypeGet? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonCenterApiRequestTypeGet(query: (json['query'] as String?) ?? '');
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A POST request
@immutable
final class TonCenterApiRequestTypePost extends TonCenterApiRequestType {
  TonCenterApiRequestTypePost({required this.payload});

  /// [payload] Payload of the request
  final String payload;

  static const String constructor = 'tonCenterApiRequestTypePost';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'payload': payload,
    '@type': constructor,
  };

  static TonCenterApiRequestTypePost? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonCenterApiRequestTypePost(
      payload: (json['payload'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
