import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the link for downloading the official Telegram application to be
/// used when the current user invites friends to Telegram
/// Returns [HttpUrl]
@immutable
final class GetApplicationDownloadLink extends TdFunction {
  const GetApplicationDownloadLink();

  static const String constructor = 'getApplicationDownloadLink';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
