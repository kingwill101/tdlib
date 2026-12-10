import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes state of the wallet of the current user on the TON blockchain
@immutable
final class TonWalletState extends TdObject {
  TonWalletState({
    required this.address,
    required this.publicKey,
    required this.gramAmount,
    required this.isBeingCreated,
    required this.isBackupEnabled,
    required this.canEnableBackup,
    required this.canExportPhrase,
  });

  /// [address] Address of the wallet; may be empty if none
  final String address;

  /// [publicKey] Public key of the wallet; may be empty if none
  final String publicKey;

  /// [gramAmount] The total owned amount, in the smallest units of TON Grams
  final int gramAmount;

  /// [isBeingCreated] True, if the wallet is being created
  final bool isBeingCreated;

  /// [isBackupEnabled] True, if backup for the wallet key is enabled
  final bool isBackupEnabled;

  /// [canEnableBackup] True, if the user can enable backup for the wallet key
  final bool canEnableBackup;

  /// [canExportPhrase] True, if the wallet key can be exported using
  /// getTonWalletSecretPhrase
  final bool canExportPhrase;

  static const String constructor = 'tonWalletState';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'address': address,
    'public_key': publicKey,
    'gram_amount': gramAmount.toString(),
    'is_being_created': isBeingCreated,
    'is_backup_enabled': isBackupEnabled,
    'can_enable_backup': canEnableBackup,
    'can_export_phrase': canExportPhrase,
    '@type': constructor,
  };

  static TonWalletState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonWalletState(
      address: (json['address'] as String?) ?? '',
      publicKey: (json['public_key'] as String?) ?? '',
      gramAmount:
          int.tryParse((json['gram_amount'] as dynamic)?.toString() ?? '') ?? 0,
      isBeingCreated: (json['is_being_created'] as bool?) ?? false,
      isBackupEnabled: (json['is_backup_enabled'] as bool?) ?? false,
      canEnableBackup: (json['can_enable_backup'] as bool?) ?? false,
      canExportPhrase: (json['can_export_phrase'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
