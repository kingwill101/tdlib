import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Claims a request received through TON Connect for processing on this
/// device
/// Returns [Ok]
@immutable
final class ClaimTonConnectRequest extends TdFunction {
  ClaimTonConnectRequest({
    required this.sessionId,
    required this.messageId,
    required this.dappRequestId,
    required this.isRejected,
  });

  /// [sessionId] Unique identifier of the TON Connect session
  final int sessionId;

  /// [messageId] Identifier of the message with the request
  final int messageId;

  /// [dappRequestId] Identifier of the request assigned by the dApp
  final String dappRequestId;

  /// [isRejected] Pass true to reject the request
  final bool isRejected;

  static const String constructor = 'claimTonConnectRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'session_id': sessionId,
    'message_id': messageId,
    'dapp_request_id': dappRequestId,
    'is_rejected': isRejected,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
