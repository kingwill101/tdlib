import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the default icon name for a folder. Can be called synchronously
/// Returns [ChatFolderIcon]
@immutable
final class GetChatFolderDefaultIconName extends TdFunction {
  GetChatFolderDefaultIconName({this.folder});

  /// [folder] Chat folder
  final ChatFolder? folder;

  static const String constructor = 'getChatFolderDefaultIconName';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'folder': folder?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
