import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns the RTMP URL for streaming to a live story; requires
/// can_post_stories administrator right for channel chats
/// Returns [RtmpUrl]
@immutable
final class GetLiveStoryRtmpUrl extends TdFunction {
  GetLiveStoryRtmpUrl({required this.chatId});

  /// [chatId] Chat identifier
  final int chatId;

  static const String constructor = 'getLiveStoryRtmpUrl';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'chat_id': chatId,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
