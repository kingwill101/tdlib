import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains the secret phrase of a TON wallet
@immutable
final class TonWalletSecretPhrase extends TdObject {
  TonWalletSecretPhrase({required this.secretPhrase});

  /// [secretPhrase] The secret phrase as a space-separated list of words
  final String secretPhrase;

  static const String constructor = 'tonWalletSecretPhrase';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'secret_phrase': secretPhrase,
    '@type': constructor,
  };

  static TonWalletSecretPhrase? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletSecretPhrase(
      secretPhrase: (json['secret_phrase'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
