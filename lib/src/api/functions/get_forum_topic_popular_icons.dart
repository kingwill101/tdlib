import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the list of custom emoji that are most often used as icons of
/// recent topics in a forum supergroup chat
/// Returns [Stickers]
@immutable
final class GetForumTopicPopularIcons extends TdFunction {
  GetForumTopicPopularIcons({required this.chatId});

  /// [chatId] Identifier of the chat
  final int chatId;

  static const String constructor = 'getForumTopicPopularIcons';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
