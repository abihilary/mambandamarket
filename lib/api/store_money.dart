import 'package:flutter/foundation.dart';

import 'api_client.dart';

/// A shop's money on deliveries (doc 20): how it takes payment for items the
/// rider carries, and the deliveries booked from its listings.

int? _i(Object? v) => v is num ? v.round() : int.tryParse('${v ?? ''}');
String? _s(Object? v) {
  final t = v?.toString().trim();
  return t == null || t.isEmpty ? null : t;
}

/// `collect_for_me`: the rider collects the item price and Mambanda pays the
/// shop. `self`: the buyer pays the shop directly. Null: never chosen, which
/// buyers see as `self`.
class DeliveryPayment {
  const DeliveryPayment({this.hasStore = true, this.mode, this.network, this.msisdnMasked, this.name});

  final bool hasStore;
  final String? mode;
  final String? network;
  final String? msisdnMasked;
  final String? name;

  bool get collects => mode == 'collect_for_me';

  factory DeliveryPayment.fromJson(Map<String, dynamic> j) {
    final remit = (j['remit'] as Map?)?.cast<String, dynamic>();
    return DeliveryPayment(
      hasStore: j['has_store'] != false,
      mode: _s(j['mode']),
      network: _s(remit?['network']),
      msisdnMasked: _s(remit?['msisdn_masked']),
      name: _s(remit?['name']),
    );
  }
}

/// One delivery booked from the shop's listing, as the shop needs to see it:
/// when the rider comes, the code they show, and the shop's money.
class SellerDeliveryOrder {
  const SellerDeliveryOrder({
    required this.id,
    this.reference,
    this.itemTitle,
    this.status,
    this.stage,
    this.itemPayment,
    this.itemCents,
    this.codAmountCents = 0,
    this.sellerPayoutCents,
    this.remitStatus = 'none',
    this.remittedAt,
    this.pickupCode,
    this.carrierName,
    this.promiseBy,
    this.createdAt,
  });

  final String id;
  final String? reference;
  final String? itemTitle;
  final String? status;
  final String? stage;
  final String? itemPayment;
  final int? itemCents;
  final int codAmountCents;
  final int? sellerPayoutCents;
  final String remitStatus;
  final DateTime? remittedAt;
  final String? pickupCode;
  final String? carrierName;
  final DateTime? promiseBy;
  final DateTime? createdAt;

  bool get paidAtDoor => itemPayment == 'door' && codAmountCents > 0;

  static SellerDeliveryOrder? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final id = _s(j['id']);
    if (id == null) return null;
    return SellerDeliveryOrder(
      id: id,
      reference: _s(j['reference']),
      itemTitle: _s(j['item_title']),
      status: _s(j['status']),
      stage: _s(j['stage']),
      itemPayment: _s(j['item_payment']),
      itemCents: _i(j['item_cents']),
      codAmountCents: _i(j['cod_amount_cents']) ?? 0,
      sellerPayoutCents: _i(j['seller_payout_cents']),
      remitStatus: _s(j['remit_status']) ?? 'none',
      remittedAt: DateTime.tryParse('${j['remitted_at'] ?? ''}')?.toLocal(),
      pickupCode: _s(j['pickup_code']),
      carrierName: _s(j['carrier_name']),
      promiseBy: DateTime.tryParse('${j['promise_by'] ?? ''}')?.toLocal(),
      createdAt: DateTime.tryParse('${j['created_at'] ?? ''}')?.toLocal(),
    );
  }
}

class StoreMoneyRepository {
  StoreMoneyRepository._();
  static final StoreMoneyRepository instance = StoreMoneyRepository._();

  Future<DeliveryPayment> payment() async {
    final json = await ApiClient.instance.get('/me/store/delivery-payment') as Map<String, dynamic>;
    return DeliveryPayment.fromJson(json);
  }

  /// [msisdn] may be left out to keep the number already saved.
  Future<DeliveryPayment> setPayment({required String mode, String? msisdn, String? name}) async {
    final json = await ApiClient.instance.put('/me/store/delivery-payment', {
      'mode': mode,
      if (msisdn != null && msisdn.trim().isNotEmpty) 'remit_msisdn': msisdn.trim(),
      if (name != null && name.trim().isNotEmpty) 'remit_name': name.trim(),
    }) as Map<String, dynamic>;
    return DeliveryPayment.fromJson(json);
  }

  Future<List<SellerDeliveryOrder>> orders() async {
    try {
      final json = await ApiClient.instance.get('/me/store/delivery-orders') as Map<String, dynamic>;
      return [for (final r in (json['orders'] as List? ?? const [])) ?SellerDeliveryOrder.fromJson(r)];
    } catch (e) {
      debugPrint('[store-money] could not load delivery orders ($e)');
      rethrow;
    }
  }
}
