import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Joins an active video chat. Returns the join response payload for tgcalls
/// Returns [Text]
@immutable
final class JoinVideoChat extends TdFunction {
  JoinVideoChat({
    required this.groupCallId,
    this.participantId,
    this.joinParameters,
    required this.inviteHash,
  });

  /// [groupCallId] Group call identifier
  final int groupCallId;

  /// [participantId] Identifier of a group call participant that will be used
  /// to join the call; pass null to join as self
  final MessageSender? participantId;

  /// [joinParameters] Parameters to join the call
  final GroupCallJoinParameters? joinParameters;

  /// [inviteHash] Invite hash as received from internalLinkTypeVideoChat
  final String inviteHash;

  static const String constructor = 'joinVideoChat';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'group_call_id': groupCallId,
    'participant_id': participantId?.toJson(),
    'join_parameters': joinParameters?.toJson(),
    'invite_hash': inviteHash,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
