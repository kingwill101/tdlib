import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Changes the type of the default reaction for the current user
/// Returns [Ok]
@immutable
final class SetDefaultReactionType extends TdFunction {
  SetDefaultReactionType({this.reactionType});

  /// [reactionType] New type of the default reaction. The paid reaction can't
  /// be set as default
  final ReactionType? reactionType;

  static const String constructor = 'setDefaultReactionType';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'reaction_type': reactionType?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
