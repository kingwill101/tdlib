import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends a simple network request to the Telegram servers via a proxy; for
/// testing only. Can be called before authorization
/// Returns [Ok]
@immutable
final class TestProxy extends TdFunction {
  TestProxy({this.proxy, required this.dcId, required this.timeout});

  /// [proxy] The proxy to test
  final Proxy? proxy;

  /// [dcId] Identifier of a datacenter with which to test the connection
  final int dcId;

  /// [timeout] The maximum overall timeout for the request
  final double timeout;

  static const String constructor = 'testProxy';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'proxy': proxy?.toJson(),
    'dc_id': dcId,
    'timeout': timeout,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
