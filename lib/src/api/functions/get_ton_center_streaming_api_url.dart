import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns a URL for the TON Center Streaming API
/// Returns [TonCenterStreamingApiUrl]
@immutable
final class GetTonCenterStreamingApiUrl extends TdFunction {
  const GetTonCenterStreamingApiUrl();

  static const String constructor = 'getTonCenterStreamingApiUrl';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
