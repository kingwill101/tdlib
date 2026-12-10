import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes all welcome messages of a chat; requires can_send_welcome_messages
/// administrator right in the chat
/// Returns [Ok]
@immutable
final class DeleteAllChatWelcomeMessages extends TdFunction {
  DeleteAllChatWelcomeMessages({required this.chatId});

  /// [chatId] The identifier of the chat
  final int chatId;

  static const String constructor = 'deleteAllChatWelcomeMessages';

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
