import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes a setting of a bot
@immutable
sealed class BotSetting extends TdObject {
  const BotSetting();

  static const String constructor = 'botSetting';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [BotSettingAllowsUsersToCreateTopics]
  /// [BotSettingCallbackQueryMode]
  /// [BotSettingCanCommunicateWithBots]
  /// [BotSettingCanConnectToBusiness]
  /// [BotSettingCanJoinGroups]
  /// [BotSettingCanManageBots]
  /// [BotSettingCanReadAllGroupMessages]
  /// [BotSettingHasTopicSidebar]
  /// [BotSettingHasTopics]
  /// [BotSettingInlineFeedback]
  /// [BotSettingInlineQueryPlaceholder]
  /// [BotSettingIsGuard]
  /// [BotSettingIsInline]
  /// [BotSettingNeedLocation]
  /// [BotSettingSupportsGuestQueries]
  static BotSetting? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case BotSettingAllowsUsersToCreateTopics.constructor:
        return BotSettingAllowsUsersToCreateTopics.fromJson(json);

      case BotSettingCallbackQueryMode.constructor:
        return BotSettingCallbackQueryMode.fromJson(json);

      case BotSettingCanCommunicateWithBots.constructor:
        return BotSettingCanCommunicateWithBots.fromJson(json);

      case BotSettingCanConnectToBusiness.constructor:
        return BotSettingCanConnectToBusiness.fromJson(json);

      case BotSettingCanJoinGroups.constructor:
        return BotSettingCanJoinGroups.fromJson(json);

      case BotSettingCanManageBots.constructor:
        return BotSettingCanManageBots.fromJson(json);

      case BotSettingCanReadAllGroupMessages.constructor:
        return BotSettingCanReadAllGroupMessages.fromJson(json);

      case BotSettingHasTopicSidebar.constructor:
        return BotSettingHasTopicSidebar.fromJson(json);

      case BotSettingHasTopics.constructor:
        return BotSettingHasTopics.fromJson(json);

      case BotSettingInlineFeedback.constructor:
        return BotSettingInlineFeedback.fromJson(json);

      case BotSettingInlineQueryPlaceholder.constructor:
        return BotSettingInlineQueryPlaceholder.fromJson(json);

      case BotSettingIsGuard.constructor:
        return BotSettingIsGuard.fromJson(json);

      case BotSettingIsInline.constructor:
        return BotSettingIsInline.fromJson(json);

      case BotSettingNeedLocation.constructor:
        return BotSettingNeedLocation.fromJson(json);

      case BotSettingSupportsGuestQueries.constructor:
        return BotSettingSupportsGuestQueries.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether users can create and delete topics in the
/// chat with the bot
@immutable
final class BotSettingAllowsUsersToCreateTopics extends BotSetting {
  BotSettingAllowsUsersToCreateTopics({
    required this.allowsUsersToCreateTopics,
  });

  /// [allowsUsersToCreateTopics] True, if users can create and delete topics in
  /// the chat with the bot
  final bool allowsUsersToCreateTopics;

  static const String constructor = 'botSettingAllowsUsersToCreateTopics';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'allows_users_to_create_topics': allowsUsersToCreateTopics,
    '@type': constructor,
  };

  static BotSettingAllowsUsersToCreateTopics? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return BotSettingAllowsUsersToCreateTopics(
      allowsUsersToCreateTopics:
          (json['allows_users_to_create_topics'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing how callback queries are received by the bot
@immutable
final class BotSettingCallbackQueryMode extends BotSetting {
  BotSettingCallbackQueryMode({this.mode});

  /// [mode] The new mode
  final BotCallbackQueryMode? mode;

  static const String constructor = 'botSettingCallbackQueryMode';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'mode': mode?.toJson(),
    '@type': constructor,
  };

  static BotSettingCallbackQueryMode? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingCallbackQueryMode(
      mode: BotCallbackQueryMode.fromJson(tdMapFromJson(json['mode'])),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can communicate with other bots in
/// groups, private chats, and through business accounts
@immutable
final class BotSettingCanCommunicateWithBots extends BotSetting {
  BotSettingCanCommunicateWithBots({required this.canCommunicateWithBots});

  /// [canCommunicateWithBots] True, if the bot can communicate with other bots
  /// in groups, private chats, and through business accounts
  final bool canCommunicateWithBots;

  static const String constructor = 'botSettingCanCommunicateWithBots';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_communicate_with_bots': canCommunicateWithBots,
    '@type': constructor,
  };

  static BotSettingCanCommunicateWithBots? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return BotSettingCanCommunicateWithBots(
      canCommunicateWithBots:
          (json['can_communicate_with_bots'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot supports connection to user
/// accounts for chat automation
@immutable
final class BotSettingCanConnectToBusiness extends BotSetting {
  BotSettingCanConnectToBusiness({required this.canConnectToBusiness});

  /// [canConnectToBusiness] True, if the bot supports connection to user
  /// accounts for chat automation
  final bool canConnectToBusiness;

  static const String constructor = 'botSettingCanConnectToBusiness';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_connect_to_business': canConnectToBusiness,
    '@type': constructor,
  };

  static BotSettingCanConnectToBusiness? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingCanConnectToBusiness(
      canConnectToBusiness: (json['can_connect_to_business'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can be invited to basic group and
/// supergroup chats
@immutable
final class BotSettingCanJoinGroups extends BotSetting {
  BotSettingCanJoinGroups({required this.canJoinGroups});

  /// [canJoinGroups] True, if the bot can be invited to basic group and
  /// supergroup chats
  final bool canJoinGroups;

  static const String constructor = 'botSettingCanJoinGroups';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_join_groups': canJoinGroups,
    '@type': constructor,
  };

  static BotSettingCanJoinGroups? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingCanJoinGroups(
      canJoinGroups: (json['can_join_groups'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can manage other bots
@immutable
final class BotSettingCanManageBots extends BotSetting {
  BotSettingCanManageBots({required this.canManageBots});

  /// [canManageBots] True, if the bot can manage other bots
  final bool canManageBots;

  static const String constructor = 'botSettingCanManageBots';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_manage_bots': canManageBots,
    '@type': constructor,
  };

  static BotSettingCanManageBots? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingCanManageBots(
      canManageBots: (json['can_manage_bots'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can read all messages in basic
/// group or supergroup chats and not just those addressed to the bot
@immutable
final class BotSettingCanReadAllGroupMessages extends BotSetting {
  BotSettingCanReadAllGroupMessages({required this.canReadAllGroupMessages});

  /// [canReadAllGroupMessages] True, if the bot can read all messages in basic
  /// group or supergroup chats and not just those addressed to the bot
  final bool canReadAllGroupMessages;

  static const String constructor = 'botSettingCanReadAllGroupMessages';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'can_read_all_group_messages': canReadAllGroupMessages,
    '@type': constructor,
  };

  static BotSettingCanReadAllGroupMessages? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return BotSettingCanReadAllGroupMessages(
      canReadAllGroupMessages:
          (json['can_read_all_group_messages'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether topics of the bot are shown in a sidebar
@immutable
final class BotSettingHasTopicSidebar extends BotSetting {
  BotSettingHasTopicSidebar({required this.hasTopicSidebar});

  /// [hasTopicSidebar] True, if the bot has topics, which are shown in a
  /// sidebar
  final bool hasTopicSidebar;

  static const String constructor = 'botSettingHasTopicSidebar';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'has_topic_sidebar': hasTopicSidebar,
    '@type': constructor,
  };

  static BotSettingHasTopicSidebar? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingHasTopicSidebar(
      hasTopicSidebar: (json['has_topic_sidebar'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot has topics
@immutable
final class BotSettingHasTopics extends BotSetting {
  BotSettingHasTopics({required this.hasTopics});

  /// [hasTopics] True, if the bot has topics
  final bool hasTopics;

  static const String constructor = 'botSettingHasTopics';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'has_topics': hasTopics,
    '@type': constructor,
  };

  static BotSettingHasTopics? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingHasTopics(
      hasTopics: (json['has_topics'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing the share of chosen inline query results that are
/// received by the bot in updateNewChosenInlineResult
@immutable
final class BotSettingInlineFeedback extends BotSetting {
  BotSettingInlineFeedback({required this.shareDenominator});

  /// [shareDenominator] Denominator of the share of chosen inline query results
  /// that are received by the bot; the bot receives 1 out of share_denominator
  /// chosen results. Must be one of 1, 10, 100, or 1000; pass 0 to stop
  /// receiving chosen inline query results
  final int shareDenominator;

  static const String constructor = 'botSettingInlineFeedback';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'share_denominator': shareDenominator,
    '@type': constructor,
  };

  static BotSettingInlineFeedback? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingInlineFeedback(
      shareDenominator: (json['share_denominator'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing the placeholder for inline queries to the bot
@immutable
final class BotSettingInlineQueryPlaceholder extends BotSetting {
  BotSettingInlineQueryPlaceholder({required this.placeholder});

  /// [placeholder] Placeholder for inline queries (displayed in the application
  /// input field); pass an empty string to use the default placeholder
  final String placeholder;

  static const String constructor = 'botSettingInlineQueryPlaceholder';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'placeholder': placeholder,
    '@type': constructor,
  };

  static BotSettingInlineQueryPlaceholder? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return BotSettingInlineQueryPlaceholder(
      placeholder: (json['placeholder'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can be set as a guard bot in
/// supergroup chats
@immutable
final class BotSettingIsGuard extends BotSetting {
  BotSettingIsGuard({required this.isGuard});

  /// [isGuard] True, if the bot can be set as a guard bot in supergroup chats
  final bool isGuard;

  static const String constructor = 'botSettingIsGuard';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'is_guard': isGuard,
    '@type': constructor,
  };

  static BotSettingIsGuard? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingIsGuard(isGuard: (json['is_guard'] as bool?) ?? false);
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot supports inline queries
@immutable
final class BotSettingIsInline extends BotSetting {
  BotSettingIsInline({required this.isInline});

  /// [isInline] True, if the bot supports inline queries
  final bool isInline;

  static const String constructor = 'botSettingIsInline';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'is_inline': isInline,
    '@type': constructor,
  };

  static BotSettingIsInline? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingIsInline(isInline: (json['is_inline'] as bool?) ?? false);
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the location of the user is expected to be
/// sent with every inline query to the bot
@immutable
final class BotSettingNeedLocation extends BotSetting {
  BotSettingNeedLocation({required this.needLocation});

  /// [needLocation] True, if the location of the user is expected to be sent
  /// with every inline query to the bot
  final bool needLocation;

  static const String constructor = 'botSettingNeedLocation';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'need_location': needLocation,
    '@type': constructor,
  };

  static BotSettingNeedLocation? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingNeedLocation(
      needLocation: (json['need_location'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// A setting for managing whether the bot can be queried by username from any
/// non-secret chat
@immutable
final class BotSettingSupportsGuestQueries extends BotSetting {
  BotSettingSupportsGuestQueries({required this.supportsGuestQueries});

  /// [supportsGuestQueries] True, if the bot can be queried by username from
  /// any non-secret chat
  final bool supportsGuestQueries;

  static const String constructor = 'botSettingSupportsGuestQueries';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'supports_guest_queries': supportsGuestQueries,
    '@type': constructor,
  };

  static BotSettingSupportsGuestQueries? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return BotSettingSupportsGuestQueries(
      supportsGuestQueries: (json['supports_guest_queries'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
