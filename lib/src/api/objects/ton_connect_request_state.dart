import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes state of a request received from a dApp through TON Connect
@immutable
sealed class TonConnectRequestState extends TdObject {
  const TonConnectRequestState();

  static const String constructor = 'tonConnectRequestState';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonConnectRequestStateAccepted]
  /// [TonConnectRequestStatePending]
  /// [TonConnectRequestStateRejected]
  static TonConnectRequestState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonConnectRequestStateAccepted.constructor:
        return TonConnectRequestStateAccepted.fromJson(json);

      case TonConnectRequestStatePending.constructor:
        return TonConnectRequestStatePending.fromJson(json);

      case TonConnectRequestStateRejected.constructor:
        return TonConnectRequestStateRejected.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The request was accepted
@immutable
final class TonConnectRequestStateAccepted extends TonConnectRequestState {
  const TonConnectRequestStateAccepted();

  static const String constructor = 'tonConnectRequestStateAccepted';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectRequestStateAccepted? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectRequestStateAccepted();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The request must be accepted or rejected if it hasn't expired yet
@immutable
final class TonConnectRequestStatePending extends TonConnectRequestState {
  TonConnectRequestStatePending({required this.expirationDate});

  /// [expirationDate] Point in time (Unix timestamp) when the request will
  /// expire or has expired
  final int expirationDate;

  static const String constructor = 'tonConnectRequestStatePending';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'expiration_date': expirationDate,
    '@type': constructor,
  };

  static TonConnectRequestStatePending? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonConnectRequestStatePending(
      expirationDate: (json['expiration_date'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The request was rejected
@immutable
final class TonConnectRequestStateRejected extends TonConnectRequestState {
  const TonConnectRequestStateRejected();

  static const String constructor = 'tonConnectRequestStateRejected';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectRequestStateRejected? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectRequestStateRejected();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
