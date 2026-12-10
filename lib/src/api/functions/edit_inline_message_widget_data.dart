import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Edits data of a widget in an inline message sent via the bot; for bots
/// only
/// Returns [Ok]
@immutable
final class EditInlineMessageWidgetData extends TdFunction {
  EditInlineMessageWidgetData({
    required this.inlineMessageId,
    required this.editPublicData,
    required this.publicData,
    required this.editChatData,
    required this.chatData,
  });

  /// [inlineMessageId] Inline message identifier
  final String inlineMessageId;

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

  static const String constructor = 'editInlineMessageWidgetData';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'inline_message_id': inlineMessageId,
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
