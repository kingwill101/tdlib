import 'package:meta/meta.dart';

import '../extensions/data_class_extensions.dart';
import '../tdapi.dart';

/// Describes state of an on-chain gift purchase offer
@immutable
sealed class GiftOnChainPurchaseOfferState extends TdObject {
  const GiftOnChainPurchaseOfferState();

  static const String constructor = 'giftOnChainPurchaseOfferState';

  @override
  String getConstructor() => constructor;

  /// Inherited by:
  /// [GiftOnChainPurchaseOfferStateAccepted]
  /// [GiftOnChainPurchaseOfferStateCanceled]
  /// [GiftOnChainPurchaseOfferStateCanceling]
  /// [GiftOnChainPurchaseOfferStateDeclined]
  /// [GiftOnChainPurchaseOfferStateExpired]
  /// [GiftOnChainPurchaseOfferStatePending]
  /// [GiftOnChainPurchaseOfferStateSettled]
  static GiftOnChainPurchaseOfferState? fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    switch (json['@type']) {
      case GiftOnChainPurchaseOfferStateAccepted.constructor:
        return GiftOnChainPurchaseOfferStateAccepted.fromJson(json);

      case GiftOnChainPurchaseOfferStateCanceled.constructor:
        return GiftOnChainPurchaseOfferStateCanceled.fromJson(json);

      case GiftOnChainPurchaseOfferStateCanceling.constructor:
        return GiftOnChainPurchaseOfferStateCanceling.fromJson(json);

      case GiftOnChainPurchaseOfferStateDeclined.constructor:
        return GiftOnChainPurchaseOfferStateDeclined.fromJson(json);

      case GiftOnChainPurchaseOfferStateExpired.constructor:
        return GiftOnChainPurchaseOfferStateExpired.fromJson(json);

      case GiftOnChainPurchaseOfferStatePending.constructor:
        return GiftOnChainPurchaseOfferStatePending.fromJson(json);

      case GiftOnChainPurchaseOfferStateSettled.constructor:
        return GiftOnChainPurchaseOfferStateSettled.fromJson(json);

      default:
        return null;
    }
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer was accepted and the gift was transferred to the TON wallet of
/// the buyer
@immutable
final class GiftOnChainPurchaseOfferStateAccepted
    extends GiftOnChainPurchaseOfferState {
  const GiftOnChainPurchaseOfferStateAccepted();

  static const String constructor = 'giftOnChainPurchaseOfferStateAccepted';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static GiftOnChainPurchaseOfferStateAccepted? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const GiftOnChainPurchaseOfferStateAccepted();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer was canceled
@immutable
final class GiftOnChainPurchaseOfferStateCanceled
    extends GiftOnChainPurchaseOfferState {
  GiftOnChainPurchaseOfferStateCanceled({
    required this.refundAmount,
    required this.fineAmount,
  });

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams; -1 if unknown
  final int refundAmount;

  /// [fineAmount] The fine for the cancellation of the offer, in the smallest
  /// units of TON Grams; -1 if unknown
  final int fineAmount;

  static const String constructor = 'giftOnChainPurchaseOfferStateCanceled';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'refund_amount': refundAmount.toString(),
    'fine_amount': fineAmount.toString(),
    '@type': constructor,
  };

  static GiftOnChainPurchaseOfferStateCanceled? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainPurchaseOfferStateCanceled(
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
          0,
      fineAmount:
          int.tryParse((json['fine_amount'] as dynamic)?.toString() ?? '') ?? 0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer is being canceled and the buyer is being refunded
@immutable
final class GiftOnChainPurchaseOfferStateCanceling
    extends GiftOnChainPurchaseOfferState {
  const GiftOnChainPurchaseOfferStateCanceling();

  static const String constructor = 'giftOnChainPurchaseOfferStateCanceling';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static GiftOnChainPurchaseOfferStateCanceling? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const GiftOnChainPurchaseOfferStateCanceling();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer was declined
@immutable
final class GiftOnChainPurchaseOfferStateDeclined
    extends GiftOnChainPurchaseOfferState {
  GiftOnChainPurchaseOfferStateDeclined({required this.refundAmount});

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams; -1 if unknown
  final int refundAmount;

  static const String constructor = 'giftOnChainPurchaseOfferStateDeclined';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'refund_amount': refundAmount.toString(),
    '@type': constructor,
  };

  static GiftOnChainPurchaseOfferStateDeclined? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainPurchaseOfferStateDeclined(
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer has expired and the buyer was refunded
@immutable
final class GiftOnChainPurchaseOfferStateExpired
    extends GiftOnChainPurchaseOfferState {
  GiftOnChainPurchaseOfferStateExpired({required this.refundAmount});

  /// [refundAmount] The amount returned to the buyer, in the smallest units of
  /// TON Grams; -1 if unknown
  final int refundAmount;

  static const String constructor = 'giftOnChainPurchaseOfferStateExpired';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'refund_amount': refundAmount.toString(),
    '@type': constructor,
  };

  static GiftOnChainPurchaseOfferStateExpired? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return GiftOnChainPurchaseOfferStateExpired(
      refundAmount:
          int.tryParse((json['refund_amount'] as dynamic)?.toString() ?? '') ??
          0,
    );
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer is waiting for a response from the owner of the gift
@immutable
final class GiftOnChainPurchaseOfferStatePending
    extends GiftOnChainPurchaseOfferState {
  const GiftOnChainPurchaseOfferStatePending();

  static const String constructor = 'giftOnChainPurchaseOfferStatePending';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static GiftOnChainPurchaseOfferStatePending? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const GiftOnChainPurchaseOfferStatePending();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}

/// The offer was accepted and executed on the TON blockchain; the gift is
/// being transferred to the buyer
@immutable
final class GiftOnChainPurchaseOfferStateSettled
    extends GiftOnChainPurchaseOfferState {
  const GiftOnChainPurchaseOfferStateSettled();

  static const String constructor = 'giftOnChainPurchaseOfferStateSettled';

  @override
  String getConstructor() => constructor;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{'@type': constructor};

  static GiftOnChainPurchaseOfferStateSettled? fromJson(
    Map<String, dynamic>? json,
  ) {
    if (json == null) {
      return null;
    }

    return const GiftOnChainPurchaseOfferStateSettled();
  }

  @override
  bool operator ==(Object other) => overriddenEquality(other);

  @override
  int get hashCode => overriddenHashCode;
}
