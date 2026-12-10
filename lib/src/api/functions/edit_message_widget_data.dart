import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Edits data of a widget sent by the bot; for bots only
/// Returns [Ok]
@immutable
final class EditMessageWidgetData extends TdFunction {
  EditMessageWidgetData({
    required this.chatId,
    required this.messageId,
    required this.editPublicData,
    required this.publicData,
    required this.editChatData,
    required this.chatData,
  });

  /// [chatId] The chat the message belongs to
  final int chatId;

  /// [messageId] Identifier of the widget message
  final int messageId;

  /// [editPublicData] Pass true to edit public data of the widget
  final bool editPublicData;

  /// [publicData] New public data of the widget; ignored if edit_public_data is
  /// false
  final String publicData;

  /// [editChatData] Pass true to edit data of the widget that is specific to
  /// the chat
  final bool editChatData;

  /// [chatData] New data of the widget that is specific to the chat; ignored if
  /// edit_chat_data is false
  final String chatData;

  static const String constructor = 'editMessageWidgetData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'message_id': messageId,
    'edit_public_data': editPublicData,
    'public_data': publicData,
    'edit_chat_data': editChatData,
    'chat_data': chatData,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
