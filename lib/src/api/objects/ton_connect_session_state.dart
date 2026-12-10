import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes state of a TON Connect session
@immutable
sealed class TonConnectSessionState extends TdObject {
  const TonConnectSessionState();

  static const String constructor = 'tonConnectSessionState';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonConnectSessionStateClosed]
  /// [TonConnectSessionStateClosing]
  /// [TonConnectSessionStatePending]
  /// [TonConnectSessionStateReady]
  static TonConnectSessionState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonConnectSessionStateClosed.constructor:
        return TonConnectSessionStateClosed.fromJson(json);

      case TonConnectSessionStateClosing.constructor:
        return TonConnectSessionStateClosing.fromJson(json);

      case TonConnectSessionStatePending.constructor:
        return TonConnectSessionStatePending.fromJson(json);

      case TonConnectSessionStateReady.constructor:
        return TonConnectSessionStateReady.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The session is closed
@immutable
final class TonConnectSessionStateClosed extends TonConnectSessionState {
  const TonConnectSessionStateClosed();

  static const String constructor = 'tonConnectSessionStateClosed';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectSessionStateClosed? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectSessionStateClosed();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The session is being closed
@immutable
final class TonConnectSessionStateClosing extends TonConnectSessionState {
  const TonConnectSessionStateClosing();

  static const String constructor = 'tonConnectSessionStateClosing';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectSessionStateClosing? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectSessionStateClosing();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The session is pending
@immutable
final class TonConnectSessionStatePending extends TonConnectSessionState {
  const TonConnectSessionStatePending();

  static const String constructor = 'tonConnectSessionStatePending';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectSessionStatePending? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectSessionStatePending();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The session is ready
@immutable
final class TonConnectSessionStateReady extends TonConnectSessionState {
  const TonConnectSessionStateReady();

  static const String constructor = 'tonConnectSessionStateReady';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static TonConnectSessionStateReady? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const TonConnectSessionStateReady();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
