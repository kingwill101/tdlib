import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Resends an authentication code to the user. Works only when the current
/// authorization state is authorizationStateWaitCode,
/// authorization_state.code_info.next_type is not null, and the
/// server-specified timeout has passed, or when the current authorization
/// state is authorizationStateWaitEmailCode
/// Returns [Ok]
@immutable
final class ResendAuthenticationCode extends TdFunction {
  ResendAuthenticationCode({this.reason});

  /// [reason] Reason for code resending; pass null if unknown
  final ResendCodeReason? reason;

  static const String constructor = 'resendAuthenticationCode';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'reason': reason?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
