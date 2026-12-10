import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the current public data of a widget. Must be called only if the
/// widget is visible on the screen and asked to poll its public data
/// Returns [WidgetPublicData]
@immutable
final class GetWidgetPublicData extends TdFunction {
  GetWidgetPublicData({required this.chatId, required this.messageId});

  /// [chatId] Identifier of the chat with the message
  final int chatId;

  /// [messageId] Identifier of the widget message. The message must not be
  /// scheduled
  final int messageId;

  static const String constructor = 'getWidgetPublicData';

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
