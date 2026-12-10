import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns names of upgraded gift collections whose NFTs can be used as
/// background_nft_address in setTonWalletCardStickers; can be used only if
/// getOption("can_use_ton_wallet")
/// Returns [UpgradedGiftCollectionNames]
@immutable
final class GetTonWalletCardBackgroundGiftCollectionNames extends TdFunction {
  const GetTonWalletCardBackgroundGiftCollectionNames();

  static const String constructor =
      'getTonWalletCardBackgroundGiftCollectionNames';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
