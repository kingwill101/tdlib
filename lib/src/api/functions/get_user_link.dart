import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Returns an HTTPS link that can be used to get information about the
/// current user
/// Returns [UserLink]
@immutable
final class GetUserLink extends TdFunction {
  GetUserLink({
    required this.removeMessagesFee,
    required this.returnPermanentLink,
    required this.revokePreviousLinks,
  });

  /// [removeMessagesFee] Pass true to get a link that allows other users to
  /// send unpaid messages to the current user. By default, a temporary link is
  /// returned in this case
  final bool removeMessagesFee;

  /// [returnPermanentLink] Pass true to get a permanent link; ignored if
  /// remove_messages_fee is false. Can be used only if can_get_permanent_link
  /// is true in a previously received userLink
  final bool returnPermanentLink;

  /// [revokePreviousLinks] Pass true to revoke previously created links that
  /// allow other users to send unpaid messages to the current user; ignored if
  /// remove_messages_fee is false. If return_permanent_link is true, then the
  /// permanent link is revoked too; otherwise, only temporary links are revoked
  final bool revokePreviousLinks;

  static const String constructor = 'getUserLink';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'remove_messages_fee': removeMessagesFee,
    'return_permanent_link': returnPermanentLink,
    'revoke_previous_links': revokePreviousLinks,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
