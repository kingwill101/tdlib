import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the tag or custom title of a chat member; requires can_manage_tags
/// administrator right to change the tag of other users; for basic groups and
/// supergroups only
/// Returns [Ok]
@immutable
final class SetChatMemberTag extends TdFunction {
  SetChatMemberTag({
    required this.chatId,
    required this.userId,
    required this.tag,
  });

  /// [chatId] Chat identifier
  final int chatId;

  /// [userId] Identifier of the user whose tag is changed. Chats can't have
  /// member tags
  final int userId;

  /// [tag] The new tag of the member in the chat; 0-16 characters without emoji
  final String tag;

  static const String constructor = 'setChatMemberTag';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'user_id': userId,
    'tag': tag,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
