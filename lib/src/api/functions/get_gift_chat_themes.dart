import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns gift chat themes available to the current user
/// Returns [GiftChatThemes]
@immutable
final class GetGiftChatThemes extends TdFunction {
  GetGiftChatThemes({required this.offset, required this.limit});

  /// [offset] Offset of the first entry to return as received from the previous
  /// request; use an empty string to get the first chunk of results
  final String offset;

  /// [limit] The maximum number of chat themes to return
  final int limit;

  static const String constructor = 'getGiftChatThemes';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'offset': offset,
    'limit': limit,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
