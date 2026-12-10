import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about a request to connect the user's TON wallet to a
/// dApp using TON Connect
@immutable
final class TonConnectConnectRequest extends TdObject {
  TonConnectConnectRequest({required this.manifestUrl, required this.items});

  /// [manifestUrl] URL of the manifest of the dApp
  final String manifestUrl;

  /// [items] Items requested from the wallet
  final List<TonConnectConnectItem> items;

  static const String constructor = 'tonConnectConnectRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'manifest_url': manifestUrl,
    'items': items.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static TonConnectConnectRequest? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectConnectRequest(
      manifestUrl: (json['manifest_url'] as String?) ?? '',
      items: List<TonConnectConnectItem>.from(
        tdListFromJson(json['items'])
            .map((item) => TonConnectConnectItem.fromJson(tdMapFromJson(item)))
            .whereType<TonConnectConnectItem>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
