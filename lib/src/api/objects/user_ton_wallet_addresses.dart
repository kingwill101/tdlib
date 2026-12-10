import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a list of TON wallet addresses of users
@immutable
final class UserTonWalletAddresses extends TdObject {
  UserTonWalletAddresses({required this.addresses});

  /// [addresses] A list of TON wallet addresses
  final List<UserTonWalletAddress> addresses;

  static const String constructor = 'userTonWalletAddresses';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'addresses': addresses.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static UserTonWalletAddresses? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UserTonWalletAddresses(
      addresses: List<UserTonWalletAddress>.from(
        tdListFromJson(json['addresses'])
            .map((item) => UserTonWalletAddress.fromJson(tdMapFromJson(item)))
            .whereType<UserTonWalletAddress>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
