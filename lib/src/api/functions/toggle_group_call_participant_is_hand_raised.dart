import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Toggles whether a group call participant's hand is raised; for video chats
/// only
/// Returns [Ok]
@immutable
final class ToggleGroupCallParticipantIsHandRaised extends TdFunction {
  ToggleGroupCallParticipantIsHandRaised({
    required this.groupCallId,
    this.participantId,
    required this.isHandRaised,
  });

  /// [groupCallId] Group call identifier
  final int groupCallId;

  /// [participantId] Participant identifier
  final MessageSender? participantId;

  /// [isHandRaised] Pass true if the user's hand needs to be raised. Only the
  /// user's own hand can be raised. Requires groupCall.can_be_managed right to
  /// lower other users' hands
  final bool isHandRaised;

  static const String constructor = 'toggleGroupCallParticipantIsHandRaised';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'group_call_id': groupCallId,
    'participant_id': participantId?.toJson(),
    'is_hand_raised': isHandRaised,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
