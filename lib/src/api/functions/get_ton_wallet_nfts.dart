import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns NFTs stored on the TON wallet of the user; can be used only if
/// getOption("can_use_ton_wallet"). The result also includes NFTs of the user
/// that are put up for sale using a fixed-price sale contract
/// Returns [TonNfts]
@immutable
final class GetTonWalletNfts extends TdFunction {
  GetTonWalletNfts({required this.offset, required this.limit});

  /// [offset] Offset of the first entry to return as received from the previous
  /// request; use an empty string to get the first chunk of results
  final String offset;

  /// [limit] The maximum number of NFTs to be returned; must be positive and
  /// can't be greater than 20
  final int limit;

  static const String constructor = 'getTonWalletNfts';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'offset': offset,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
