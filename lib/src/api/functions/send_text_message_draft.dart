import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Sends a draft for a text message being generated; for bots only
/// Returns [Ok]
@immutable
final class SendTextMessageDraft extends TdFunction {
  SendTextMessageDraft({
    required this.chatId,
    required this.forumTopicId,
    required this.draftId,
    required this.canStop,
    required this.keepOnStop,
    this.text,
  });

  /// [chatId] Chat identifier
  final int chatId;

  /// [forumTopicId] The identifier of the forum topic in which the message will
  /// be sent; pass 0 if none
  final int forumTopicId;

  /// [draftId] Unique identifier of the draft
  final int draftId;

  /// [canStop] Pass true to show the user a button to stop further drafts
  final bool canStop;

  /// [keepOnStop] Pass true to keep the current draft when the user stops
  /// further generation
  final bool keepOnStop;

  /// [text] Draft text of the message; pass null to show a "Thinking..."
  /// placeholder
  final FormattedText? text;

  static const String constructor = 'sendTextMessageDraft';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'forum_topic_id': forumTopicId,
    'draft_id': draftId,
    'can_stop': canStop,
    'keep_on_stop': keepOnStop,
    'text': text?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
