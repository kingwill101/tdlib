import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes how callback queries are received by a bot
@immutable
sealed class BotCallbackQueryMode extends TdObject {
  const BotCallbackQueryMode();

  static const String constructor = 'botCallbackQueryMode';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [BotCallbackQueryModeAuto]
  /// [BotCallbackQueryModeDefault]
  /// [BotCallbackQueryModeInline]
  static BotCallbackQueryMode? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case BotCallbackQueryModeAuto.constructor:
        return BotCallbackQueryModeAuto.fromJson(json);

      case BotCallbackQueryModeDefault.constructor:
        return BotCallbackQueryModeDefault.fromJson(json);

      case BotCallbackQueryModeInline.constructor:
        return BotCallbackQueryModeInline.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Callback queries are received in updateNewInlineCallbackQuery instead of
/// updateNewCallbackQuery if the message with the button is inaccessible to
/// the bot. Rarely, the message can still be inaccessible to the bot in
/// updateNewCallbackQuery
@immutable
final class BotCallbackQueryModeAuto extends BotCallbackQueryMode {
  const BotCallbackQueryModeAuto();

  static const String constructor = 'botCallbackQueryModeAuto';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static BotCallbackQueryModeAuto? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const BotCallbackQueryModeAuto();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Callback queries are always received in updateNewCallbackQuery; the
/// message with the button can be inaccessible to the bot
@immutable
final class BotCallbackQueryModeDefault extends BotCallbackQueryMode {
  const BotCallbackQueryModeDefault();

  static const String constructor = 'botCallbackQueryModeDefault';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static BotCallbackQueryModeDefault? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const BotCallbackQueryModeDefault();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Callback queries are always received in updateNewInlineCallbackQuery
/// instead of updateNewCallbackQuery
@immutable
final class BotCallbackQueryModeInline extends BotCallbackQueryMode {
  const BotCallbackQueryModeInline();

  static const String constructor = 'botCallbackQueryModeInline';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static BotCallbackQueryModeInline? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return const BotCallbackQueryModeInline();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
