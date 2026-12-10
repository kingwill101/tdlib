import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Shows an upgraded gift from the TON wallet of the current user on a
/// profile page or hides it from all profile pages; the gift remains in the
/// wallet
/// Returns [Ok]
@immutable
final class DisplayUpgradedGift extends TdFunction {
  DisplayUpgradedGift({this.ownerId, required this.name});

  /// [ownerId] Identifier of the current user or a channel chat owned by the
  /// current user on whose profile page the gift will be shown; pass null to
  /// hide the gift from all profile pages
  final MessageSender? ownerId;

  /// [name] Unique name of the upgraded gift
  final String name;

  static const String constructor = 'displayUpgradedGift';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'owner_id': ownerId?.toJson(),
    'name': name,
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
