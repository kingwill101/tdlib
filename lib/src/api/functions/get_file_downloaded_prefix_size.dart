import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the size of the downloaded prefix of a file from a given offset,
/// in bytes
/// Returns [FileDownloadedPrefixSize]
@immutable
final class GetFileDownloadedPrefixSize extends TdFunction {
  GetFileDownloadedPrefixSize({required this.fileId, required this.offset});

  /// [fileId] Identifier of the file
  final int fileId;

  /// [offset] Offset from which the downloaded prefix size needs to be
  /// calculated
  final int offset;

  static const String constructor = 'getFileDownloadedPrefixSize';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'file_id': fileId,
    'offset': offset,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
