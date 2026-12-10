import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a web proxy carrier: an HTTPS relay page, which carries traffic
/// of a web proxy and must be loaded by the application as the top-level
/// document of a hidden web view. Before loading the page, the application
/// must arrange for an object named carrier.bridge_object_name to be defined
/// in the top-level document whenever its origin is exactly carrier.origin,
/// and in no other document or frame. The object must be read-only and must
/// have two members: a method postMessage(value), which passes an ArrayBuffer
/// or a typed array to processWebProxyCarrierMessage as
/// webProxyCarrierMessageBinary, passes a string as
/// webProxyCarrierMessageText, and rejects any other value; and a property
/// onmessage, which the page sets to a function. The application delivers
/// data to the page by calling that function with an object {data: value},
/// where value is an ArrayBuffer for binary data and a string for text. Each
/// carrier needs its own web view
@immutable
final class WebProxyCarrier extends TdObject {
  WebProxyCarrier({
    required this.id,
    required this.proxyId,
    required this.url,
    required this.origin,
    required this.pathPrefix,
    required this.bridgeObjectName,
    required this.isTemporary,
  });

  /// [id] Unique identifier of the carrier
  final int id;

  /// [proxyId] Identifier of the added proxy that uses the carrier; 0 if the
  /// carrier is used by pingProxy or testProxy
  final int proxyId;

  /// [url] The HTTPS URL to load. The URL contains the capability for the proxy
  /// and a fragment, which must be kept; the URL must never be logged or shown
  /// to the user
  final String url;

  /// [origin] Origin of the relay page, for example,
  /// "https://proxy.example.com". The web view must not be allowed to navigate
  /// to another origin
  final String origin;

  /// [pathPrefix] The only path prefix on carrier.origin from which the page
  /// may load resources or to which it may send requests, for example, "/" or
  /// "/relay/"
  final String pathPrefix;

  /// [bridgeObjectName] Name of the object to define in the top-level document;
  /// currently, always "TelegramWebProxy"
  final String bridgeObjectName;

  /// [isTemporary] True, if the carrier is needed only to test the proxy and
  /// will be closed after the test. The application may refuse to open such
  /// carriers, for example, to avoid creating a web view for every saved proxy
  final bool isTemporary;

  static const String constructor = 'webProxyCarrier';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'proxy_id': proxyId,
    'url': url,
    'origin': origin,
    'path_prefix': pathPrefix,
    'bridge_object_name': bridgeObjectName,
    'is_temporary': isTemporary,
    '@type': constructor,
  };

  static WebProxyCarrier? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WebProxyCarrier(
      id: (json['id'] as int?) ?? 0,
      proxyId: (json['proxy_id'] as int?) ?? 0,
      url: (json['url'] as String?) ?? '',
      origin: (json['origin'] as String?) ?? '',
      pathPrefix: (json['path_prefix'] as String?) ?? '',
      bridgeObjectName: (json['bridge_object_name'] as String?) ?? '',
      isTemporary: (json['is_temporary'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
