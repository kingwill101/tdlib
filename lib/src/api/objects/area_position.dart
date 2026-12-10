import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes position of a rectangular area on story media or a TON wallet
/// card
@immutable
final class AreaPosition extends TdObject {
  AreaPosition({
    required this.xPercentage,
    required this.yPercentage,
    required this.widthPercentage,
    required this.heightPercentage,
    required this.rotationAngle,
    required this.cornerRadiusPercentage,
  });

  /// [xPercentage] The abscissa of the rectangle's center, as a percentage of
  /// the media or the card width
  final double xPercentage;

  /// [yPercentage] The ordinate of the rectangle's center, as a percentage of
  /// the media or the card height
  final double yPercentage;

  /// [widthPercentage] The width of the rectangle, as a percentage of the media
  /// or the card width
  final double widthPercentage;

  /// [heightPercentage] The height of the rectangle, as a percentage of the
  /// media or the card height
  final double heightPercentage;

  /// [rotationAngle] Clockwise rotation angle of the rectangle, in degrees;
  /// 0-360
  final double rotationAngle;

  /// [cornerRadiusPercentage] The radius of the rectangle corner rounding, as a
  /// percentage of the media or the card width
  final double cornerRadiusPercentage;

  static const String constructor = 'areaPosition';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'x_percentage': xPercentage,
    'y_percentage': yPercentage,
    'width_percentage': widthPercentage,
    'height_percentage': heightPercentage,
    'rotation_angle': rotationAngle,
    'corner_radius_percentage': cornerRadiusPercentage,
    '@type': constructor,
  };

  static AreaPosition? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return AreaPosition(
      xPercentage: ((json['x_percentage'] as num?) ?? 0.0).toDouble(),
      yPercentage: ((json['y_percentage'] as num?) ?? 0.0).toDouble(),
      widthPercentage: ((json['width_percentage'] as num?) ?? 0.0).toDouble(),
      heightPercentage: ((json['height_percentage'] as num?) ?? 0.0).toDouble(),
      rotationAngle: ((json['rotation_angle'] as num?) ?? 0.0).toDouble(),
      cornerRadiusPercentage:
          ((json['corner_radius_percentage'] as num?) ?? 0.0).toDouble(),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
