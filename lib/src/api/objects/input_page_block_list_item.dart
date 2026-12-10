import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes an item of a list page block to be sent
@immutable
final class InputPageBlockListItem extends TdObject {
  InputPageBlockListItem({
    required this.blocks,
    required this.hasCheckbox,
    required this.isChecked,
    required this.value,
    required this.type,
  });

  /// [blocks] Item blocks
  final List<InputPageBlock> blocks;

  /// [hasCheckbox] True, if the item has a checkbox
  final bool hasCheckbox;

  /// [isChecked] True, if the item is checked
  final bool isChecked;

  /// [value] Value of the item; pass 0 for unordered lists
  final int value;

  /// [type] Type of item numbering; pass "a" for lowercase letters, "A" for
  /// uppercase letters, "i" for lowercase Roman numerals, "I" for uppercase
  /// Roman numerals, "1" for decimal numbers, or an empty string for unordered
  /// lists
  final String type;

  static const String constructor = 'inputPageBlockListItem';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'blocks': blocks.map((item) => item.toJson()).toList(),
    'has_checkbox': hasCheckbox,
    'is_checked': isChecked,
    'value': value,
    'type': type,
    '@type': constructor,
  };

  static InputPageBlockListItem? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return InputPageBlockListItem(
      blocks: List<InputPageBlock>.from(
        tdListFromJson(json['blocks'])
            .map((item) => InputPageBlock.fromJson(tdMapFromJson(item)))
            .whereType<InputPageBlock>(),
      ),
      hasCheckbox: (json['has_checkbox'] as bool?) ?? false,
      isChecked: (json['is_checked'] as bool?) ?? false,
      value: (json['value'] as int?) ?? 0,
      type: (json['type'] as String?) ?? '',
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
