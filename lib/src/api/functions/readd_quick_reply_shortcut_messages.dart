import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Re-adds quick reply messages that failed to add. Can be called only for
/// messages for which messageSendingStateFailed.can_retry is true and after
/// the time specified in messageSendingStateFailed.retry_after has passed. If
/// a message is re-added, the corresponding message that failed to send is
/// deleted. Returns the sent messages in the same order as the message
/// identifiers passed in message_ids. If a message can't be re-added, null
/// will be returned instead of the message
/// Returns [QuickReplyMessages]
@immutable
final class ReaddQuickReplyShortcutMessages extends TdFunction {
  ReaddQuickReplyShortcutMessages({
    required this.shortcutName,
    required this.messageIds,
  });

  /// [shortcutName] Name of the target shortcut
  final String shortcutName;

  /// [messageIds] Identifiers of the quick reply messages to re-add. Message
  /// identifiers must be in a strictly increasing order
  final List<int> messageIds;

  static const String constructor = 'readdQuickReplyShortcutMessages';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'shortcut_name': shortcutName,
    'message_ids': messageIds.map((item) => item).toList(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
