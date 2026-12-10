import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Passes a message, which the page of a web proxy carrier passed to
/// postMessage of the bridge object, to TDLib. Must be called in the order in
/// which the messages were passed. Can be called before authorization
/// Returns [Ok]
@immutable
final class ProcessWebProxyCarrierMessage extends TdFunction {
  ProcessWebProxyCarrierMessage({required this.carrierId, this.message});

  /// [carrierId] Identifier of the carrier
  final int carrierId;

  /// [message] The received message
  final WebProxyCarrierMessage? message;

  static const String constructor = 'processWebProxyCarrierMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'carrier_id': carrierId,
    'message': message?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
