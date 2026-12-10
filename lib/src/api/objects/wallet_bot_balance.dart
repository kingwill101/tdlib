import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes balance of the current user in the bot https://t.me/walt
@immutable
final class WalletBotBalance extends TdObject {
  WalletBotBalance({required this.hasBalance, required this.url});

  /// [hasBalance] True, if the user has a positive TON Gram balance
  final bool hasBalance;

  /// [url] The URL to open to launch the bot; may be empty if none
  final String url;

  static const String constructor = 'walletBotBalance';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'has_balance': hasBalance,
    'url': url,
    '@type': constructor,
  };

  static WalletBotBalance? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WalletBotBalance(
      hasBalance: (json['has_balance'] as bool?) ?? false,
      url: (json['url'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
