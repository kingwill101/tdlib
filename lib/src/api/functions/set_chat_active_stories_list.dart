import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the story list in which stories from the chat are shown
/// Returns [Ok]
@immutable
final class SetChatActiveStoriesList extends TdFunction {
  SetChatActiveStoriesList({required this.chatId, this.storyList});

  /// [chatId] Identifier of the chat that posted stories
  final int chatId;

  /// [storyList] New list for active stories posted by the chat
  final StoryList? storyList;

  static const String constructor = 'setChatActiveStoriesList';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'story_list': storyList?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
