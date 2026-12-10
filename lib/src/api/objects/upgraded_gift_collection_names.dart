import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains a list of names of upgraded gift collections. The name of the
/// collection of an upgraded gift is the part of upgradedGift.name before the
/// last "-"
@immutable
final class UpgradedGiftCollectionNames extends TdObject {
  UpgradedGiftCollectionNames({required this.names});

  /// [names] The names
  final List<String> names;

  static const String constructor = 'upgradedGiftCollectionNames';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'names': names.map((item) => item).toList(),
    '@type': constructor,
  };

  static UpgradedGiftCollectionNames? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return UpgradedGiftCollectionNames(
      names: List<String>.from(
        tdListFromJson(json['names'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
