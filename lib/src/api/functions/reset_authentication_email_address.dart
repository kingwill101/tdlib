import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Resets the login email address. May return an error with a message
/// "TASK_ALREADY_EXISTS" if the reset is still pending. Works only when the
/// current authorization state is authorizationStateWaitEmailCode and
/// authorization_state.email_address_reset_state != null
/// Returns [Ok]
@immutable
final class ResetAuthenticationEmailAddress extends TdFunction {
  const ResetAuthenticationEmailAddress();

  static const String constructor = 'resetAuthenticationEmailAddress';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
