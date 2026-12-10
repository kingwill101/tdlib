import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns tags used in Saved Messages or a Saved Messages topic
/// Returns [SavedMessagesTags]
@immutable
final class GetSavedMessagesTags extends TdFunction {
  GetSavedMessagesTags({required this.savedMessagesTopicId});

  /// [savedMessagesTopicId] Identifier of the Saved Messages topic whose tags
  /// will be returned; pass 0 to get all Saved Messages tags
  final int savedMessagesTopicId;

  static const String constructor = 'getSavedMessagesTags';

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
