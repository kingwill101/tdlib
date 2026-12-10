import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents expected receiver of a TON wallet transfer
@immutable
sealed class TonWalletTransferReceiver extends TdObject {
  const TonWalletTransferReceiver();

  static const String constructor = 'tonWalletTransferReceiver';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [TonWalletTransferReceiverAddress]
  /// [TonWalletTransferReceiverUser]
  static TonWalletTransferReceiver? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case TonWalletTransferReceiverAddress.constructor:
        return TonWalletTransferReceiverAddress.fromJson(json);

      case TonWalletTransferReceiverUser.constructor:
        return TonWalletTransferReceiverUser.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The receiver is specified by its address
@immutable
final class TonWalletTransferReceiverAddress extends TonWalletTransferReceiver {
  TonWalletTransferReceiverAddress({required this.address});

  /// [address] Address of the receiver. Use getAddressTonWallet to get
  /// information about the user's TON wallet
  final String address;

  static const String constructor = 'tonWalletTransferReceiverAddress';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'address': address,
    '@type': constructor,
  };

  static TonWalletTransferReceiverAddress? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return TonWalletTransferReceiverAddress(
      address: (json['address'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The receiver is specified by its username
@immutable
final class TonWalletTransferReceiverUser extends TonWalletTransferReceiver {
  TonWalletTransferReceiverUser({required this.username});

  /// [username] Username of the user. Use searchPublicChat to find the user,
  /// check that it is a regular user, and then use createUserTonWallet to get
  /// information about the user's TON wallet
  final String username;

  static const String constructor = 'tonWalletTransferReceiverUser';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'username': username,
    '@type': constructor,
  };

  static TonWalletTransferReceiverUser? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletTransferReceiverUser(
      username: (json['username'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
