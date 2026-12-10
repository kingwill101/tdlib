import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains an HTTPS URL that can be used to get information about a user
@immutable
final class UserLink extends TdObject {
  UserLink({
    required this.url,
    required this.expiresIn,
    required this.canGetPermanentLink,
  });

  /// [url] The URL
  final String url;

  /// [expiresIn] Remaining time for which the link is valid, in seconds; 0 if
  /// the link is permanent
  final int expiresIn;

  /// [canGetPermanentLink] True, if a permanent link to the current user can be
  /// received; false if all links to the current user expire
  final bool canGetPermanentLink;

  static const String constructor = 'userLink';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'url': url,
    'expires_in': expiresIn,
    'can_get_permanent_link': canGetPermanentLink,
    '@type': constructor,
  };

  static UserLink? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UserLink(
      url: (json['url'] as String?) ?? '',
      expiresIn: (json['expires_in'] as int?) ?? 0,
      canGetPermanentLink: (json['can_get_permanent_link'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
