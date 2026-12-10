import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Contains information about a phone number
@immutable
final class PhoneNumberInfo extends TdObject {
  PhoneNumberInfo({
    this.country,
    required this.countryCallingCode,
    required this.formattedPhoneNumber,
    required this.isAnonymous,
  });

  /// [country] Information about the country to which the phone number belongs;
  /// may be null
  final CountryInfo? country;

  /// [countryCallingCode] The part of the phone number denoting the country
  /// calling code or a part of it
  final String countryCallingCode;

  /// [formattedPhoneNumber] The phone number without the country calling code
  /// formatted according to local rules. Expected digits are returned as '-',
  /// but even more digits might be entered by the user
  final String formattedPhoneNumber;

  /// [isAnonymous] True, if the phone number was bought at https://fragment.com
  /// and isn't tied to a SIM card. Information about the phone number can be
  /// received using getCollectibleItemInfo
  final bool isAnonymous;

  static const String constructor = 'phoneNumberInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'country': country?.toJson(),
    'country_calling_code': countryCallingCode,
    'formatted_phone_number': formattedPhoneNumber,
    'is_anonymous': isAnonymous,
    '@type': constructor,
  };

  static PhoneNumberInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return PhoneNumberInfo(
      country: CountryInfo.fromJson(tdMapFromJson(json['country'])),
      countryCallingCode: (json['country_calling_code'] as String?) ?? '',
      formattedPhoneNumber: (json['formatted_phone_number'] as String?) ?? '',
      isAnonymous: (json['is_anonymous'] as bool?) ?? false,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
