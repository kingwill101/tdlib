import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the secret phrase of the user's TON wallet. Works only if
/// tonWalletState.can_export_phrase is true
/// Returns [TonWalletSecretPhrase]
@immutable
final class GetTonWalletSecretPhrase extends TdFunction {
  GetTonWalletSecretPhrase({required this.password});

  /// [password] Password of the current user; pass an empty string unless an
  /// error with a message "PASSWORD_MISSING" was received for a passwordless
  /// request
  final String password;

  static const String constructor = 'getTonWalletSecretPhrase';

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
