import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes type of widget query
@immutable
sealed class WidgetQueryType extends TdObject {
  const WidgetQueryType();

  static const String constructor = 'widgetQueryType';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [WidgetQueryTypeData]
  /// [WidgetQueryTypeSentTransaction]
  /// [WidgetQueryTypeSignData]
  static WidgetQueryType? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case WidgetQueryTypeData.constructor:
        return WidgetQueryTypeData.fromJson(json);

      case WidgetQueryTypeSentTransaction.constructor:
        return WidgetQueryTypeSentTransaction.fromJson(json);

      case WidgetQueryTypeSignData.constructor:
        return WidgetQueryTypeSignData.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The query contains data for the bot
@immutable
final class WidgetQueryTypeData extends WidgetQueryType {
  WidgetQueryTypeData({required this.withWallet});

  /// [withWallet] True, if the TON wallet card of the user who sends the query
  /// is sent to the bot along with the query
  final bool withWallet;

  static const String constructor = 'widgetQueryTypeData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'with_wallet': withWallet,
    '@type': constructor,
  };

  static WidgetQueryTypeData? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetQueryTypeData(
      withWallet: (json['with_wallet'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The query notifies the bot about a transaction sent from a TON wallet of
/// the user who sends the query
@immutable
final class WidgetQueryTypeSentTransaction extends WidgetQueryType {
  WidgetQueryTypeSentTransaction({this.wallet, required this.msgHash});

  /// [wallet] The wallet from which the transaction was sent
  final WidgetQueryWallet? wallet;

  /// [msgHash] Value of msg_hash of the transaction
  final String msgHash;

  static const String constructor = 'widgetQueryTypeSentTransaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'wallet': wallet?.toJson(),
    'msg_hash': msgHash,
    '@type': constructor,
  };

  static WidgetQueryTypeSentTransaction? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetQueryTypeSentTransaction(
      wallet: WidgetQueryWallet.fromJson(tdMapFromJson(json['wallet'])),
      msgHash: (json['msg_hash'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The query contains data signed by a TON wallet of the user who sends the
/// query
@immutable
final class WidgetQueryTypeSignData extends WidgetQueryType {
  WidgetQueryTypeSignData({this.wallet, required this.signData});

  /// [wallet] The wallet that signed the data
  final WidgetQueryWallet? wallet;

  /// [signData] JSON-serialized signed data
  final String signData;

  static const String constructor = 'widgetQueryTypeSignData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'wallet': wallet?.toJson(),
    'sign_data': signData,
    '@type': constructor,
  };

  static WidgetQueryTypeSignData? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WidgetQueryTypeSignData(
      wallet: WidgetQueryWallet.fromJson(tdMapFromJson(json['wallet'])),
      signData: (json['sign_data'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
