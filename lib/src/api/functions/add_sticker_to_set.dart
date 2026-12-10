import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Adds a new sticker to a set
/// Returns [Ok]
@immutable
final class AddStickerToSet extends TdFunction {
  AddStickerToSet({required this.userId, required this.name, this.sticker});

  /// [userId] Sticker set owner; ignored for regular users
  final int userId;

  /// [name] Sticker set name. The sticker set must be owned by the current
  /// user, and contain fewer than 200 stickers for custom emoji sticker sets
  /// and fewer than 120 otherwise
  final String name;

  /// [sticker] Sticker to add to the set
  final NewSticker? sticker;

  static const String constructor = 'addStickerToSet';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'name': name,
    'sticker': sticker?.toJson(),
    '@type': constructor,
  };

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
