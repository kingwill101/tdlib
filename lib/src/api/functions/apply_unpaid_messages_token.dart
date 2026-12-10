import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Allows the current user to send unpaid messages to the given user, who
/// requires payment for incoming messages, using a token from an internal
/// link of the type internalLinkTypePublicChat,
/// internalLinkTypeUserPhoneNumber, or internalLinkTypeUserToken. The first
/// message sent to the user will be preceded by a
/// messageUnpaidMessagesAllowedByLink message. Repeated calls and calls for
/// the current user have no effect
/// Returns [Ok]
@immutable
final class ApplyUnpaidMessagesToken extends TdFunction {
  ApplyUnpaidMessagesToken({required this.userId, required this.token});

  /// [userId] Identifier of the user
  final int userId;

  /// [token] Token from the link
  final String token;

  static const String constructor = 'applyUnpaidMessagesToken';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'token': token,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
