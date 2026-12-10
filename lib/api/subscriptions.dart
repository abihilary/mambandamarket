// Seller plans, paid with MTN MoMo (server: routes/subscriptions.ts, 0101).
//
// The server decides everything that costs money: which plan family the
// account gets, the prices, and whether plans are on sale at all. The app
// shows what it is told and names only the plan, the cycle and the number.
import 'package:flutter/foundation.dart';

import 'api_client.dart';

String _text(dynamic v, String lang) {
  if (v is Map) {
    final s = v[lang] ?? v['en'];
    if (s is String && s.trim().isNotEmpty) return s.trim();
  }
  return '';
}

int _int(dynamic v) => (v as num?)?.toInt() ?? 0;

@immutable
class SubPlan {
  final String key;
  final Map<String, dynamic> _name;
  final Map<String, dynamic>? _badge;
  final int monthlyCents;
  final int annualMonthlyCents;
  final int annualCents;

  /// null = unlimited.
  final int? listingLimit;

  const SubPlan({
    required this.key,
    required Map<String, dynamic> name,
    Map<String, dynamic>? badge,
    required this.monthlyCents,
    required this.annualMonthlyCents,
    required this.annualCents,
    required this.listingLimit,
  }) : _name = name,
       _badge = badge;

  String name(String lang) => _text(_name, lang).isEmpty ? key : _text(_name, lang);
  String? badge(String lang) => _badge == null || _text(_badge, lang).isEmpty ? null : _text(_badge, lang);

  /// What one payment costs for [annual] or a month.
  int priceFor({required bool annual}) => annual ? annualCents : monthlyCents;

  factory SubPlan.fromJson(Map<String, dynamic> j) => SubPlan(
    key: j['key'].toString(),
    name: (j['name'] as Map?)?.cast<String, dynamic>() ?? const {},
    badge: (j['badge'] as Map?)?.cast<String, dynamic>(),
    monthlyCents: _int(j['monthly_cents']),
    annualMonthlyCents: _int(j['annual_monthly_cents']),
    annualCents: _int(j['annual_cents']),
    listingLimit: (j['listing_limit'] as num?)?.toInt(),
  );
}

/// The plan running now.
@immutable
class SubCurrent {
  final String plan;
  final String billingCycle;
  final DateTime? until;

  const SubCurrent({required this.plan, required this.billingCycle, this.until});

  static SubCurrent? fromJson(dynamic j) {
    if (j is! Map) return null;
    return SubCurrent(
      plan: j['plan']?.toString() ?? '',
      billingCycle: j['billing_cycle']?.toString() ?? 'monthly',
      until: DateTime.tryParse(j['current_period_end']?.toString() ?? '')?.toLocal(),
    );
  }
}

@immutable
class SubOffer {
  /// False until the founder turns plans on: the app then says so honestly.
  final bool enabled;
  final String profileType;
  final int freeListingLimit;
  final int activeListings;
  final List<SubPlan> plans;
  final SubCurrent? current;
  final bool sandbox;

  const SubOffer({
    required this.enabled,
    required this.profileType,
    required this.freeListingLimit,
    required this.activeListings,
    required this.plans,
    required this.current,
    required this.sandbox,
  });

  SubPlan? plan(String key) {
    for (final p in plans) {
      if (p.key == key) return p;
    }
    return null;
  }

  factory SubOffer.fromJson(Map<String, dynamic> j) => SubOffer(
    enabled: j['enabled'] == true,
    profileType: j['profile_type']?.toString() ?? 'individual',
    freeListingLimit: _int(j['free_listing_limit']),
    activeListings: _int(j['active_listings']),
    plans: [
      for (final p in (j['plans'] as List? ?? const []))
        if (p is Map) SubPlan.fromJson(p.cast<String, dynamic>()),
    ],
    current: SubCurrent.fromJson(j['current']),
    sandbox: (j['payments'] as Map?)?['sandbox'] == true,
  );
}

/// One payment attempt.
@immutable
class SubCheckout {
  final String id;
  final String receipt;
  final String plan;
  final int priceCents;

  /// pending | succeeded | failed
  final String status;
  final String? failureReason;
  final bool sandbox;

  const SubCheckout({
    required this.id,
    required this.receipt,
    required this.plan,
    required this.priceCents,
    required this.status,
    this.failureReason,
    this.sandbox = false,
  });

  bool get isPending => status == 'pending';
  bool get succeeded => status == 'succeeded';

  factory SubCheckout.fromJson(Map<String, dynamic> j) => SubCheckout(
    id: j['id'].toString(),
    receipt: j['receipt']?.toString() ?? '',
    plan: j['plan']?.toString() ?? '',
    priceCents: _int(j['price_cents']),
    status: j['status']?.toString() ?? 'pending',
    failureReason: j['failure_reason']?.toString(),
    sandbox: j['sandbox'] == true,
  );
}

class SubscriptionsRepository {
  SubscriptionsRepository._();
  static final SubscriptionsRepository instance = SubscriptionsRepository._();

  final _api = ApiClient.instance;

  Future<SubOffer> offer() async =>
      SubOffer.fromJson(await _api.get('/subscriptions/plans') as Map<String, dynamic>);

  Future<SubCheckout> checkout({
    required String plan,
    required bool annual,
    required String msisdn,
    String method = 'mtn_momo',
  }) async {
    final json = await _api.post('/subscriptions/checkout', {
      'plan': plan,
      'billing_cycle': annual ? 'annual' : 'monthly',
      // A hint: the server picks the operator from the number's prefix.
      'method': method,
      'msisdn': msisdn,
    }) as Map<String, dynamic>;
    return SubCheckout.fromJson((json['checkout'] as Map).cast<String, dynamic>());
  }

  /// Poll a payment. The server asks the operator on each call while it is pending.
  Future<({SubCheckout checkout, SubCurrent? current})> status(String id) async {
    final json = await _api.get('/subscriptions/checkouts/$id') as Map<String, dynamic>;
    return (
      checkout: SubCheckout.fromJson((json['checkout'] as Map).cast<String, dynamic>()),
      current: SubCurrent.fromJson(json['current']),
    );
  }
}
