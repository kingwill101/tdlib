import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Reports that the authentication code wasn't delivered via SMS to the
/// specified phone number; for official mobile applications only
/// Returns [Ok]
@immutable
final class ReportPhoneNumberCodeMissing extends TdFunction {
  ReportPhoneNumberCodeMissing({required this.mobileNetworkCode});

  /// [mobileNetworkCode] Current mobile network code
  final String mobileNetworkCode;

  static const String constructor = 'reportPhoneNumberCodeMissing';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'mobile_network_code': mobileNetworkCode,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
