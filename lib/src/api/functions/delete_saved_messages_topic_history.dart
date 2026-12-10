import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Deletes all messages in a Saved Messages topic
/// Returns [Ok]
@immutable
final class DeleteSavedMessagesTopicHistory extends TdFunction {
  DeleteSavedMessagesTopicHistory({required this.savedMessagesTopicId});

  /// [savedMessagesTopicId] Identifier of the Saved Messages topic whose
  /// messages will be deleted
  final int savedMessagesTopicId;

  static const String constructor = 'deleteSavedMessagesTopicHistory';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'saved_messages_topic_id': savedMessagesTopicId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
