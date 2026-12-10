import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Disables backup of the TON wallet of the user. Works only if
/// tonWalletState.is_backup_enabled is true
/// Returns [Ok]
@immutable
final class DisableTonWalletBackup extends TdFunction {
  DisableTonWalletBackup({required this.password});

  /// [password] Password of the current user; pass an empty string unless an
  /// error with a message "PASSWORD_MISSING" was received for a passwordless
  /// request
  final String password;

  static const String constructor = 'disableTonWalletBackup';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'password': password,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
