import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about interactions with a message
@immutable
final class MessageInteractionInfo extends TdObject {
  MessageInteractionInfo({
    required this.viewCount,
    required this.forwardCount,
    this.replyInfo,
    this.reactions,
  });

  /// [viewCount] Number of times the message was viewed
  final int viewCount;

  /// [forwardCount] Number of times the message was forwarded
  final int forwardCount;

  /// [replyInfo] Information about direct or indirect replies to the message;
  /// may be null. Currently, available only in channels with a discussion
  /// supergroup and discussion supergroups for messages that are not replies
  /// themselves
  final MessageReplyInfo? replyInfo;

  /// [reactions] The list of reactions or tags added to the message; may be
  /// null
  final MessageReactions? reactions;

  static const String constructor = 'messageInteractionInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'view_count': viewCount,
    'forward_count': forwardCount,
    'reply_info': replyInfo?.toJson(),
    'reactions': reactions?.toJson(),
    '@type': constructor,
  };

  static MessageInteractionInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return MessageInteractionInfo(
      viewCount: (json['view_count'] as int?) ?? 0,
      forwardCount: (json['forward_count'] as int?) ?? 0,
      replyInfo: MessageReplyInfo.fromJson(tdMapFromJson(json['reply_info'])),
      reactions: MessageReactions.fromJson(tdMapFromJson(json['reactions'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
