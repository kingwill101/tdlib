import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Represents a filter for the type of the chats in which to search for
/// messages
@immutable
sealed class SearchMessagesChatTypeFilter extends TdObject {
  const SearchMessagesChatTypeFilter();

  static const String constructor = 'searchMessagesChatTypeFilter';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [SearchMessagesChatTypeFilterChannel]
  /// [SearchMessagesChatTypeFilterCommunity]
  /// [SearchMessagesChatTypeFilterGroup]
  /// [SearchMessagesChatTypeFilterPrivate]
  static SearchMessagesChatTypeFilter? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case SearchMessagesChatTypeFilterChannel.constructor:
        return SearchMessagesChatTypeFilterChannel.fromJson(json);

      case SearchMessagesChatTypeFilterCommunity.constructor:
        return SearchMessagesChatTypeFilterCommunity.fromJson(json);

      case SearchMessagesChatTypeFilterGroup.constructor:
        return SearchMessagesChatTypeFilterGroup.fromJson(json);

      case SearchMessagesChatTypeFilterPrivate.constructor:
        return SearchMessagesChatTypeFilterPrivate.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Returns only messages in channel chats
@immutable
final class SearchMessagesChatTypeFilterChannel
    extends SearchMessagesChatTypeFilter {
  const SearchMessagesChatTypeFilterChannel();

  static const String constructor = 'searchMessagesChatTypeFilterChannel';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static SearchMessagesChatTypeFilterChannel? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const SearchMessagesChatTypeFilterChannel();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Returns only messages in the specified community
@immutable
final class SearchMessagesChatTypeFilterCommunity
    extends SearchMessagesChatTypeFilter {
  SearchMessagesChatTypeFilterCommunity({required this.communityId});

  /// [communityId] Identifier of the community to search in
  final int communityId;

  static const String constructor = 'searchMessagesChatTypeFilterCommunity';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'community_id': communityId,
    '@type': constructor,
  };

  static SearchMessagesChatTypeFilterCommunity? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return SearchMessagesChatTypeFilterCommunity(
      communityId: (json['community_id'] as int?) ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Returns only messages in basic group and supergroup chats
@immutable
final class SearchMessagesChatTypeFilterGroup
    extends SearchMessagesChatTypeFilter {
  const SearchMessagesChatTypeFilterGroup();

  static const String constructor = 'searchMessagesChatTypeFilterGroup';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static SearchMessagesChatTypeFilterGroup? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const SearchMessagesChatTypeFilterGroup();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// Returns only messages in private chats
@immutable
final class SearchMessagesChatTypeFilterPrivate
    extends SearchMessagesChatTypeFilter {
  const SearchMessagesChatTypeFilterPrivate();

  static const String constructor = 'searchMessagesChatTypeFilterPrivate';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static SearchMessagesChatTypeFilterPrivate? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const SearchMessagesChatTypeFilterPrivate();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
