import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about a reaction to a message
@immutable
final class MessageReaction extends TdObject {
  MessageReaction({
    this.type,
    required this.totalCount,
    required this.isChosen,
    this.usedSenderId,
    required this.recentSenderIds,
  });

  /// [type] Type of the reaction
  final ReactionType? type;

  /// [totalCount] Number of times the reaction was added
  final int totalCount;

  /// [isChosen] True, if the reaction is chosen by the current user
  final bool isChosen;

  /// [usedSenderId] Identifier of the message sender used by the current user
  /// to add the reaction; may be null if unknown or the reaction isn't chosen
  final MessageSender? usedSenderId;

  /// [recentSenderIds] Identifiers of at most 3 recent message senders who
  /// added the reaction; available in private, basic group and supergroup chats
  final List<MessageSender> recentSenderIds;

  static const String constructor = 'messageReaction';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'type': type?.toJson(),
    'total_count': totalCount,
    'is_chosen': isChosen,
    'used_sender_id': usedSenderId?.toJson(),
    'recent_sender_ids': recentSenderIds.map((item) => item.toJson()).toList(),
    '@type': constructor,
  };

  static MessageReaction? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return MessageReaction(
      type: ReactionType.fromJson(tdMapFromJson(json['type'])),
      totalCount: (json['total_count'] as int?) ?? 0,
      isChosen: (json['is_chosen'] as bool?) ?? false,
      usedSenderId: MessageSender.fromJson(
        tdMapFromJson(json['used_sender_id']),
      ),
      recentSenderIds: List<MessageSender>.from(
        tdListFromJson(json['recent_sender_ids'])
            .map((item) => MessageSender.fromJson(tdMapFromJson(item)))
            .whereType<MessageSender>(),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
