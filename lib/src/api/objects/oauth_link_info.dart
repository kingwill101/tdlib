import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Information about the OAuth authorization
@immutable
final class OauthLinkInfo extends TdObject {
  OauthLinkInfo({
    required this.userId,
    required this.url,
    required this.domain,
    required this.fromApp,
    required this.verifiedAppName,
    required this.botUserId,
    required this.requestWriteAccess,
    required this.requestPhoneNumberAccess,
    required this.requestTonWalletAccess,
    required this.dappClientId,
    required this.tonConnectManifestUrl,
    required this.tonProofPayload,
    required this.browser,
    required this.platform,
    required this.ipAddress,
    required this.location,
    required this.matchCodeFirst,
    required this.matchCodes,
  });

  /// [userId] Identifier of the user for whom the link was generated; may be 0
  /// if unknown. The corresponding user may be unknown. If the user is logged
  /// in to the application, then they must be chosen for authorization by
  /// default
  final int userId;

  /// [url] An HTTP URL where the user authorizes
  final String url;

  /// [domain] A domain of the URL
  final String domain;

  /// [fromApp] True, if the authorization originates from an application
  final bool fromApp;

  /// [verifiedAppName] Verified name of the application; if empty, then
  /// "Unverified App" must be shown instead
  final String verifiedAppName;

  /// [botUserId] User identifier of a bot linked with the website
  final int botUserId;

  /// [requestWriteAccess] True, if the user must be asked for the permission
  /// for the bot to send them messages
  final bool requestWriteAccess;

  /// [requestPhoneNumberAccess] True, if the user must be asked for the
  /// permission to share their phone number
  final bool requestPhoneNumberAccess;

  /// [requestTonWalletAccess] True, if access to the user's TON wallet is
  /// requested by the app. If true and the user agrees to give access, then use
  /// createTonConnectSession with dapp_client_id and ton_connect_manifest_url
  /// to create the TON Connect session, then
  /// setTonConnectSessionWalletClientId, then create a tonWalletOwnershipProof
  /// for the given domain with the payload ton_proof_payload, and then pass all
  /// data to acceptOauthRequest in the parameter ton_connect_connect_data
  final bool requestTonWalletAccess;

  /// [dappClientId] Hex-encoded public X25519 key of the dApp; may be empty if
  /// TON wallet access wasn't requested
  final String dappClientId;

  /// [tonConnectManifestUrl] URL of the TON Connect manifest of the dApp; may
  /// be empty if TON wallet access wasn't requested
  final String tonConnectManifestUrl;

  /// [tonProofPayload] Payload for TON wallet ownership proof; may be empty if
  /// TON wallet access wasn't requested
  final String tonProofPayload;

  /// [browser] The version of a browser used for the authorization
  final String browser;

  /// [platform] Operating system the browser is running on
  final String platform;

  /// [ipAddress] IP address from which the authorization is performed, in
  /// human-readable format
  final String ipAddress;

  /// [location] Human-readable description of a country and a region from which
  /// the authorization is performed, based on the IP address
  final String location;

  /// [matchCodeFirst] True, if a code matching dialog must be shown first and
  /// checkOauthRequestMatchCode must be called before acceptOauthRequest.
  /// Otherwise, checkOauthRequestMatchCode must not be called
  final bool matchCodeFirst;

  /// [matchCodes] The list of codes to match; may be empty if irrelevant
  final List<String> matchCodes;

  static const String constructor = 'oauthLinkInfo';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'user_id': userId,
    'url': url,
    'domain': domain,
    'from_app': fromApp,
    'verified_app_name': verifiedAppName,
    'bot_user_id': botUserId,
    'request_write_access': requestWriteAccess,
    'request_phone_number_access': requestPhoneNumberAccess,
    'request_ton_wallet_access': requestTonWalletAccess,
    'dapp_client_id': dappClientId,
    'ton_connect_manifest_url': tonConnectManifestUrl,
    'ton_proof_payload': tonProofPayload,
    'browser': browser,
    'platform': platform,
    'ip_address': ipAddress,
    'location': location,
    'match_code_first': matchCodeFirst,
    'match_codes': matchCodes.map((item) => item).toList(),
    '@type': constructor,
  };

  static OauthLinkInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    return OauthLinkInfo(
      userId: (json['user_id'] as int?) ?? 0,
      url: (json['url'] as String?) ?? '',
      domain: (json['domain'] as String?) ?? '',
      fromApp: (json['from_app'] as bool?) ?? false,
      verifiedAppName: (json['verified_app_name'] as String?) ?? '',
      botUserId: (json['bot_user_id'] as int?) ?? 0,
      requestWriteAccess: (json['request_write_access'] as bool?) ?? false,
      requestPhoneNumberAccess:
          (json['request_phone_number_access'] as bool?) ?? false,
      requestTonWalletAccess:
          (json['request_ton_wallet_access'] as bool?) ?? false,
      dappClientId: (json['dapp_client_id'] as String?) ?? '',
      tonConnectManifestUrl:
          (json['ton_connect_manifest_url'] as String?) ?? '',
      tonProofPayload: (json['ton_proof_payload'] as String?) ?? '',
      browser: (json['browser'] as String?) ?? '',
      platform: (json['platform'] as String?) ?? '',
      ipAddress: (json['ip_address'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      matchCodeFirst: (json['match_code_first'] as bool?) ?? false,
      matchCodes: List<String>.from(
        tdListFromJson(json['match_codes'])
            .map((item) => (item as dynamic)?.toString() ?? ''),
      ),
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
