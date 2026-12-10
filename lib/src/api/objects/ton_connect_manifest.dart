import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes manifest of the dApp that is being connected using TON Connect
@immutable
sealed class TonConnectManifest extends TdObject {
  const TonConnectManifest();

  static const String constructor = 'tonConnectManifest';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonConnectManifestFailed]
  /// [TonConnectManifestInfo]
  /// [TonConnectManifestInvalid]
  /// [TonConnectManifestPending]
  static TonConnectManifest? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonConnectManifestFailed.constructor:
        return TonConnectManifestFailed.fromJson(json);

      case TonConnectManifestInfo.constructor:
        return TonConnectManifestInfo.fromJson(json);

      case TonConnectManifestInvalid.constructor:
        return TonConnectManifestInvalid.fromJson(json);

      case TonConnectManifestPending.constructor:
        return TonConnectManifestPending.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The manifest has failed to download
@immutable
final class TonConnectManifestFailed extends TonConnectManifest {
  const TonConnectManifestFailed();

  static const String constructor = 'tonConnectManifestFailed';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectManifestFailed? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectManifestFailed();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The manifest is available
@immutable
final class TonConnectManifestInfo extends TonConnectManifest {
  TonConnectManifestInfo({required this.url, required this.name, this.icon});

  /// [url] URL of the dApp
  final String url;

  /// [name] Name of the dApp
  final String name;

  /// [icon] App icon in PNG or ICO format; may be null if the dApp has no icon
  final Document? icon;

  static const String constructor = 'tonConnectManifestInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'url': url,
    'name': name,
    'icon': icon?.toJson(),
    '@type': constructor,
  };

  static TonConnectManifestInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectManifestInfo(
      url: (json['url'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      icon: Document.fromJson(tdMapFromJson(json['icon'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The manifest is invalid
@immutable
final class TonConnectManifestInvalid extends TonConnectManifest {
  const TonConnectManifestInvalid();

  static const String constructor = 'tonConnectManifestInvalid';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectManifestInvalid? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectManifestInvalid();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The manifest is being downloaded
@immutable
final class TonConnectManifestPending extends TonConnectManifest {
  const TonConnectManifestPending();

  static const String constructor = 'tonConnectManifestPending';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectManifestPending? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectManifestPending();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
