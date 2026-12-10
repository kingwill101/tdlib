import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns information about a file with messages exported from another
/// application
/// Returns [MessageFileType]
@immutable
final class GetMessageFileType extends TdFunction {
  GetMessageFileType({required this.messageFileHead});

  /// [messageFileHead] Beginning of the message file; up to the first 100 lines
  final String messageFileHead;

  static const String constructor = 'getMessageFileType';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'message_file_head': messageFileHead,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
