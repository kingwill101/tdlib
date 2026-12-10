import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes the background in a specific chat
/// Returns [Ok]
@immutable
final class DeleteChatBackground extends TdFunction {
  DeleteChatBackground({required this.chatId, required this.restorePrevious});

  /// [chatId] Chat identifier
  final int chatId;

  /// [restorePrevious] Pass true to restore the previously set background. Can
  /// be used only in private and secret chats with non-deleted users if
  /// userFullInfo.set_chat_background == true. Supposed to be used from
  /// messageChatSetBackground messages with the currently set background that
  /// was set for both sides by the other user
  final bool restorePrevious;

  static const String constructor = 'deleteChatBackground';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'restore_previous': restorePrevious,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
