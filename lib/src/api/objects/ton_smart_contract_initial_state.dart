import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes initial state of a smart contract on the TON blockchain
@immutable
final class TonSmartContractInitialState extends TdObject {
  TonSmartContractInitialState({required this.code, required this.data});

  /// [code] Code of the smart contract
  final String code;

  /// [data] Initial data of the smart contract
  final String data;

  static const String constructor = 'tonSmartContractInitialState';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'code': code,
    'data': data,
    '@type': constructor,
  };

  static TonSmartContractInitialState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return TonSmartContractInitialState(
      code: (json['code'] as String?) ?? '',
      data: (json['data'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
