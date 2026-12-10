import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a set up welcome message
@immutable
final class WelcomeMessage extends TdObject {
  WelcomeMessage({required this.id, this.content});

  /// [id] Welcome message identifier; unique for the chat to which the welcome
  /// message belongs
  final int id;

  /// [content] Content of the welcome message
  final MessageContent? content;

  static const String constructor = 'welcomeMessage';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'content': content?.toJson(),
    '@type': constructor,
  };

  static WelcomeMessage? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return WelcomeMessage(
      id: (json['id'] as int?) ?? 0,
      content: MessageContent.fromJson(tdMapFromJson(json['content'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
