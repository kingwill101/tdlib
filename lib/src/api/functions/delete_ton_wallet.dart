import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes the current TON wallet of the user and creates a new one; can be
/// used only if getOption("can_use_ton_wallet")
/// Returns [Ok]
@immutable
final class DeleteTonWallet extends TdFunction {
  DeleteTonWallet({required this.password});

  /// [password] Password of the current user; pass an empty string unless an
  /// error with a message "PASSWORD_MISSING" was received for a passwordless
  /// request
  final String password;

  static const String constructor = 'deleteTonWallet';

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
