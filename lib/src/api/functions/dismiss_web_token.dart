import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Dismisses a received web token without consumption; for official Telegram
/// apps only
/// Returns [Ok]
@immutable
final class DismissWebToken extends TdFunction {
  DismissWebToken({required this.token});

  /// [token] The token to dismiss
  final String token;

  static const String constructor = 'dismissWebToken';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'token': token,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
