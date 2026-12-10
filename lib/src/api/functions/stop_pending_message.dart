import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Stops a pending message generation by a bot
/// Returns [Ok]
@immutable
final class StopPendingMessage extends TdFunction {
  StopPendingMessage({
    required this.chatId,
    this.topicId,
    required this.draftId,
  });

  /// [chatId] Identifier of the chat with the bot
  final int chatId;

  /// [topicId] Identifier of the topic in which the action is performed; pass
  /// null if none
  final MessageTopic? topicId;

  /// [draftId] Unique identifier of the message draft within the message thread
  final int draftId;

  static const String constructor = 'stopPendingMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'topic_id': topicId?.toJson(),
    'draft_id': draftId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
