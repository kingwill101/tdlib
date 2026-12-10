import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Reports that a web proxy carrier failed. TDLib closes the carrier and
/// decides whether and when to request a new one. Can be called before
/// authorization
/// Returns [Ok]
@immutable
final class ReportWebProxyCarrierError extends TdFunction {
  ReportWebProxyCarrierError({required this.carrierId, this.error});

  /// [carrierId] Identifier of the carrier
  final int carrierId;

  /// [error] The error
  final WebProxyCarrierError? error;

  static const String constructor = 'reportWebProxyCarrierError';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'carrier_id': carrierId,
    'error': error?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
