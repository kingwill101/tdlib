import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a message passed by the page of a web proxy carrier to
/// postMessage of the bridge object
@immutable
sealed class WebProxyCarrierMessage extends TdObject {
  const WebProxyCarrierMessage();

  static const String constructor = 'webProxyCarrierMessage';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [WebProxyCarrierMessageBinary]
  /// [WebProxyCarrierMessageText]
  static WebProxyCarrierMessage? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case WebProxyCarrierMessageBinary.constructor:
        return WebProxyCarrierMessageBinary.fromJson(json);

      case WebProxyCarrierMessageText.constructor:
        return WebProxyCarrierMessageText.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A binary message, passed as an ArrayBuffer or a typed array
@immutable
final class WebProxyCarrierMessageBinary extends WebProxyCarrierMessage {
  WebProxyCarrierMessageBinary({required this.data});

  /// [data] Data of the message
  final String data;

  static const String constructor = 'webProxyCarrierMessageBinary';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'data': data,
    '@type': constructor,
  };

  static WebProxyCarrierMessageBinary? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WebProxyCarrierMessageBinary(data: (json['data'] as String?) ?? '');
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A string message
@immutable
final class WebProxyCarrierMessageText extends WebProxyCarrierMessage {
  WebProxyCarrierMessageText({required this.text});

  /// [text] The string
  final String text;

  static const String constructor = 'webProxyCarrierMessageText';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'text': text,
    '@type': constructor,
  };

  static WebProxyCarrierMessageText? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WebProxyCarrierMessageText(text: (json['text'] as String?) ?? '');
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
