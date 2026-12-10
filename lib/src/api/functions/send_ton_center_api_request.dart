import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends a request to the TON Center API and returns its response in JSON
/// format
/// Returns [Text]
@immutable
final class SendTonCenterApiRequest extends TdFunction {
  SendTonCenterApiRequest({required this.endpoint, this.type});

  /// [endpoint] The path of the requested endpoint. See
  /// https://toncenter.com/api/v3/index.html for the list of supported
  /// endpoints
  final String endpoint;

  /// [type] Type of the request
  final TonCenterApiRequestType? type;

  static const String constructor = 'sendTonCenterApiRequest';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'endpoint': endpoint,
    'type': type?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
