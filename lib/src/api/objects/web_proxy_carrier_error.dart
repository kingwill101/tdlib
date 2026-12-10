import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes the reason why a web proxy carrier failed
@immutable
sealed class WebProxyCarrierError extends TdObject {
  const WebProxyCarrierError();

  static const String constructor = 'webProxyCarrierError';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [WebProxyCarrierErrorLoadFailed]
  /// [WebProxyCarrierErrorPaused]
  /// [WebProxyCarrierErrorRefused]
  /// [WebProxyCarrierErrorTerminated]
  /// [WebProxyCarrierErrorUnsupported]
  static WebProxyCarrierError? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case WebProxyCarrierErrorLoadFailed.constructor:
        return WebProxyCarrierErrorLoadFailed.fromJson(json);

      case WebProxyCarrierErrorPaused.constructor:
        return WebProxyCarrierErrorPaused.fromJson(json);

      case WebProxyCarrierErrorRefused.constructor:
        return WebProxyCarrierErrorRefused.fromJson(json);

      case WebProxyCarrierErrorTerminated.constructor:
        return WebProxyCarrierErrorTerminated.fromJson(json);

      case WebProxyCarrierErrorUnsupported.constructor:
        return WebProxyCarrierErrorUnsupported.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The page failed to load: a network, TLS, or HTTP error, or a forbidden
/// navigation
@immutable
final class WebProxyCarrierErrorLoadFailed extends WebProxyCarrierError {
  WebProxyCarrierErrorLoadFailed({required this.message});

  /// [message] The error to be logged; must not contain the URL
  final String message;

  static const String constructor = 'webProxyCarrierErrorLoadFailed';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'message': message,
    '@type': constructor,
  };

  static WebProxyCarrierErrorLoadFailed? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WebProxyCarrierErrorLoadFailed(
      message: (json['message'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The application can't open the carrier now, for example, because it is in
/// the background; TDLib will request it again after the next call to
/// setNetworkType or after a delay
@immutable
final class WebProxyCarrierErrorPaused extends WebProxyCarrierError {
  const WebProxyCarrierErrorPaused();

  static const String constructor = 'webProxyCarrierErrorPaused';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static WebProxyCarrierErrorPaused? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const WebProxyCarrierErrorPaused();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The application refused to open a temporary carrier
@immutable
final class WebProxyCarrierErrorRefused extends WebProxyCarrierError {
  const WebProxyCarrierErrorRefused();

  static const String constructor = 'webProxyCarrierErrorRefused';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static WebProxyCarrierErrorRefused? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const WebProxyCarrierErrorRefused();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The web view or its renderer process was terminated, or passing data
/// between the application and the page failed
@immutable
final class WebProxyCarrierErrorTerminated extends WebProxyCarrierError {
  const WebProxyCarrierErrorTerminated();

  static const String constructor = 'webProxyCarrierErrorTerminated';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static WebProxyCarrierErrorTerminated? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const WebProxyCarrierErrorTerminated();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The application can't open the carrier because the platform can't create
/// hidden web views or define the bridge object; TDLib will not retry until
/// the proxy is enabled again
@immutable
final class WebProxyCarrierErrorUnsupported extends WebProxyCarrierError {
  const WebProxyCarrierErrorUnsupported();

  static const String constructor = 'webProxyCarrierErrorUnsupported';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static WebProxyCarrierErrorUnsupported? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const WebProxyCarrierErrorUnsupported();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
