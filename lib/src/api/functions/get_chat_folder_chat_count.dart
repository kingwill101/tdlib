import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the approximate number of chats in a chat folder being created.
/// Main and archive chat lists must be fully preloaded for this function to
/// work correctly
/// Returns [Count]
@immutable
final class GetChatFolderChatCount extends TdFunction {
  GetChatFolderChatCount({this.folder});

  /// [folder] The new chat folder
  final ChatFolder? folder;

  static const String constructor = 'getChatFolderChatCount';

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
