import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes default parameters for text composition with AI in a chat; not
/// supported in secret chats
/// Returns [Ok]
@immutable
final class SetChatTextCompositionParameters extends TdFunction {
  SetChatTextCompositionParameters({
    required this.chatId,
    this.textCompositionParameters,
  });

  /// [chatId] Chat identifier
  final int chatId;

  /// [textCompositionParameters] New default parameters; pass null to reset
  /// them
  final TextCompositionParameters? textCompositionParameters;

  static const String constructor = 'setChatTextCompositionParameters';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    'text_composition_parameters': textCompositionParameters?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
