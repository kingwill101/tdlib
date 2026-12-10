import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Removes the ephemeral content of a message and reverts the message state
/// to the original
/// Returns [Ok]
@immutable
final class DeleteMessageEphemeralContent extends TdFunction {
  DeleteMessageEphemeralContent({
    required this.chatId,
    required this.messageId,
  });

  /// [chatId] The chat the message belongs to
  final int chatId;

  /// [messageId] Identifier of the message
  final int messageId;

  static const String constructor = 'deleteMessageEphemeralContent';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'message_id': messageId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
