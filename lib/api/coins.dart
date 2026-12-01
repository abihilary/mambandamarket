import 'package:flutter/foundation.dart';

import 'api_client.dart';
import 'config.dart';
import 'models.dart';

/// A pack of coins on sale, priced in FCFA.
@immutable
class CoinPack {
  final String key;
  final int coins;
  final int bonus;
  final int priceCents;

  const CoinPack({
    required this.key,
    required this.coins,
    required this.bonus,
    required this.priceCents,
  });

  int get total => coins + bonus;

  factory CoinPack.fromJson(Map<String, dynamic> j) => CoinPack(
    key: j['key']?.toString() ?? '',
    coins: (j['coins'] as num?)?.toInt() ?? 0,
    bonus: (j['bonus'] as num?)?.toInt() ?? 0,
    priceCents: (j['price_cents'] as num?)?.toInt() ?? 0,
  );
}

/// The three ways to boost a listing, in the order the app offers them.
const boostKinds = ['top_search', 'home_feature', 'highlight'];

@immutable
class CoinConfig {
  final List<CoinPack> packs;
  final List<String> methods;
  final Map<String, int> coinsPerDay;
  final Map<String, int> estViewsPerDay;
  final List<int> durations;
  final int coinValueCents;
  final int convertBonusPercent;

  const CoinConfig({
    this.packs = const [],
    this.methods = const ['mtn_momo'],
    this.coinsPerDay = const {},
    this.estViewsPerDay = const {},
    this.durations = const [1, 3, 7, 14],
    this.coinValueCents = 10,
    this.convertBonusPercent = 0,
  });

  /// Coins a conversion of [amountCents] earnings gives — whole coins at the
  /// base rate, plus the bonus. The server does the same sum and has the last word.
  int coinsFor(int amountCents) {
    final whole = amountCents ~/ coinValueCents;
    return whole * (100 + convertBonusPercent) ~/ 100;
  }

  factory CoinConfig.fromJson(Map<String, dynamic> j) {
    final kinds =
        (j['boost_kinds'] as Map?)?.cast<String, dynamic>() ?? const {};
    int per(Object? v, String key) => ((v as Map?)?[key] as num?)?.toInt() ?? 0;
    return CoinConfig(
      packs: [
        for (final p in (j['packs'] as List? ?? const []))
          if (p is Map) CoinPack.fromJson(p.cast<String, dynamic>()),
      ],
      methods: [
        for (final m in (j['methods'] as List? ?? const ['mtn_momo']))
          m.toString(),
      ],
      coinsPerDay: {
        for (final e in kinds.entries) e.key: per(e.value, 'coins_per_day'),
      },
      estViewsPerDay: {
        for (final e in kinds.entries) e.key: per(e.value, 'est_views_per_day'),
      },
      durations: [
        for (final d in (j['durations'] as List? ?? const [1, 3, 7, 14]))
          if (d is num) d.toInt(),
      ],
      coinValueCents: (j['coin_value_cents'] as num?)?.toInt() ?? 10,
      convertBonusPercent: (j['convert_bonus_percent'] as num?)?.toInt() ?? 0,
    );
  }
}

/// One line of wallet activity, from either pocket.
@immutable
class CoinActivity {
  final String id;

  /// 'coins' (amount in coins) or 'earnings' (amount in FCFA).
  final String pocket;
  final String kind;
  final int amount;
  final String? memo;
  final DateTime? createdAt;

  const CoinActivity({
    required this.id,
    required this.pocket,
    required this.kind,
    required this.amount,
    this.memo,
    this.createdAt,
  });

  bool get isCoins => pocket == 'coins';

  factory CoinActivity.fromJson(Map<String, dynamic> j) => CoinActivity(
    id: j['id'].toString(),
    pocket: j['pocket']?.toString() ?? 'coins',
    kind: j['kind']?.toString() ?? '',
    amount:
        (j['amount'] as num?)?.toInt() ??
        (j['amount_cents'] as num?)?.toInt() ??
        0,
    memo: j['memo']?.toString(),
    createdAt: DateTime.tryParse(j['created_at']?.toString() ?? ''),
  );
}

/// Both pockets: coins to spend, earnings to withdraw (`GET /me/coins`).
@immutable
class CoinWallet {
  final bool enabled;
  final int coins;
  final int earningsCents;
  final int minWithdrawalCents;
  final int liveBoosts;
  final CoinConfig config;
  final bool sandbox;
  final List<CoinActivity> activity;

  const CoinWallet({
    required this.enabled,
    required this.coins,
    required this.earningsCents,
    this.minWithdrawalCents = 1000,
    this.liveBoosts = 0,
    this.config = const CoinConfig(),
    this.sandbox = false,
    this.activity = const [],
  });

  factory CoinWallet.fromJson(Map<String, dynamic> j) => CoinWallet(
    enabled: j['enabled'] == true,
    coins: (j['coins'] as num?)?.toInt() ?? 0,
    earningsCents: (j['earnings_cents'] as num?)?.toInt() ?? 0,
    minWithdrawalCents: (j['min_withdrawal_cents'] as num?)?.toInt() ?? 1000,
    liveBoosts: (j['live_boosts'] as num?)?.toInt() ?? 0,
    config: j['config'] is Map
        ? CoinConfig.fromJson((j['config'] as Map).cast<String, dynamic>())
        : const CoinConfig(),
    sandbox: (j['payments'] as Map?)?['sandbox'] == true,
    activity: [
      for (final a in (j['activity'] as List? ?? const []))
        if (a is Map) CoinActivity.fromJson(a.cast<String, dynamic>()),
    ],
  );
}

/// A top-up in flight or done.
@immutable
class CoinTopup {
  final String id;
  final String receipt;
  final int coins;
  final int bonusCoins;
  final int priceCents;
  final String method;

  /// pending | succeeded | failed
  final String status;
  final String? failureReason;
  final bool sandbox;

  const CoinTopup({
    required this.id,
    required this.receipt,
    required this.coins,
    required this.bonusCoins,
    required this.priceCents,
    required this.method,
    required this.status,
    this.failureReason,
    this.sandbox = false,
  });

  int get total => coins + bonusCoins;
  bool get isPending => status == 'pending';
  bool get succeeded => status == 'succeeded';

  factory CoinTopup.fromJson(Map<String, dynamic> j) => CoinTopup(
    id: j['id'].toString(),
    receipt: j['receipt']?.toString() ?? '',
    coins: (j['coins'] as num?)?.toInt() ?? 0,
    bonusCoins: (j['bonus_coins'] as num?)?.toInt() ?? 0,
    priceCents: (j['price_cents'] as num?)?.toInt() ?? 0,
    method: j['method']?.toString() ?? 'mtn_momo',
    status: j['status']?.toString() ?? 'pending',
    failureReason: j['failure_reason']?.toString(),
    sandbox: j['sandbox'] == true,
  );
}

/// A boost on one of my listings.
@immutable
class ListingBoost {
  final String id;
  final String listingId;
  final String kind;
  final int days;
  final int coinsSpent;
  final int coinsRefunded;
  final DateTime? startsAt;
  final DateTime? endsAt;

  /// live | paused | ended, with time that ran out already folded in.
  final String state;
  final String? endedReason;
  final String? listingTitle;
  final String? listingImage;
  final String? listingCity;
  final int? listingPriceCents;

  const ListingBoost({
    required this.id,
    required this.listingId,
    required this.kind,
    required this.days,
    required this.coinsSpent,
    this.coinsRefunded = 0,
    this.startsAt,
    this.endsAt,
    required this.state,
    this.endedReason,
    this.listingTitle,
    this.listingImage,
    this.listingCity,
    this.listingPriceCents,
  });

  bool get isLive => state == 'live';
  bool get isPaused => state == 'paused';

  String? get listingImageUrl => listingImage == null
      ? null
      : AppConfig.storagePublicUrl('listing-images', listingImage!);

  factory ListingBoost.fromJson(Map<String, dynamic> j) {
    final l = (j['listing'] as Map?)?.cast<String, dynamic>();
    return ListingBoost(
      id: j['id'].toString(),
      listingId: j['listing_id']?.toString() ?? '',
      kind: j['kind']?.toString() ?? 'top_search',
      days: (j['days'] as num?)?.toInt() ?? 0,
      coinsSpent: (j['coins_spent'] as num?)?.toInt() ?? 0,
      coinsRefunded: (j['coins_refunded'] as num?)?.toInt() ?? 0,
      startsAt: DateTime.tryParse(j['starts_at']?.toString() ?? ''),
      endsAt: DateTime.tryParse(j['ends_at']?.toString() ?? ''),
      state: j['state']?.toString() ?? 'ended',
      endedReason: j['ended_reason']?.toString(),
      listingTitle: l?['title']?.toString(),
      listingImage: l?['primary_image']?.toString(),
      listingCity: l?['city']?.toString(),
      listingPriceCents: (l?['price_cents'] as num?)?.toInt(),
    );
  }
}

/// What a boost did: real views (bots and the seller are never counted),
/// chats and orders, and views per day with the boosted days marked.
@immutable
class BoostStats {
  final int views;
  final double usualViewsPerDay;
  final int chats;
  final int orders;
  final int ordersCents;
  final List<({DateTime day, int views, bool boosted})> perDay;

  const BoostStats({
    this.views = 0,
    this.usualViewsPerDay = 0,
    this.chats = 0,
    this.orders = 0,
    this.ordersCents = 0,
    this.perDay = const [],
  });

  factory BoostStats.fromJson(Map<String, dynamic> j) => BoostStats(
    views: (j['views'] as num?)?.toInt() ?? 0,
    usualViewsPerDay:
        (j['usual_views_per_day'] as num?)?.toDouble() ??
        double.tryParse(j['usual_views_per_day']?.toString() ?? '') ??
        0,
    chats: (j['chats'] as num?)?.toInt() ?? 0,
    orders: (j['orders'] as num?)?.toInt() ?? 0,
    ordersCents: (j['orders_cents'] as num?)?.toInt() ?? 0,
    perDay: [
      for (final d in (j['per_day'] as List? ?? const []))
        if (d is Map && DateTime.tryParse(d['day']?.toString() ?? '') != null)
          (
            day: DateTime.parse(d['day'].toString()),
            views: (d['views'] as num?)?.toInt() ?? 0,
            boosted: d['boosted'] == true,
          ),
    ],
  );
}

/// Coins, top-ups and boosts (`/me/coins`, `/boosts/featured`).
class CoinsRepository {
  CoinsRepository._();
  static final CoinsRepository instance = CoinsRepository._();

  final _api = ApiClient.instance;

  /// The last known balance, for screens that show it without loading.
  final ValueNotifier<int?> coins = ValueNotifier(null);

  Future<CoinWallet> wallet() async {
    final w = CoinWallet.fromJson(
      await _api.get('/me/coins') as Map<String, dynamic>,
    );
    coins.value = w.coins;
    return w;
  }

  Future<CoinTopup> startTopup({
    required String pack,
    required String method,
    required String msisdn,
  }) async {
    final json =
        await _api.post('/me/coins/topups', {
              'pack': pack,
              'method': method,
              'msisdn': msisdn,
            })
            as Map<String, dynamic>;
    return CoinTopup.fromJson((json['topup'] as Map).cast<String, dynamic>());
  }

  Future<CoinTopup> topup(String id) async {
    final json = await _api.get('/me/coins/topups/$id') as Map<String, dynamic>;
    final c = (json['coins'] as num?)?.toInt();
    if (c != null) coins.value = c;
    return CoinTopup.fromJson((json['topup'] as Map).cast<String, dynamic>());
  }

  /// Earnings → coins. [key] makes a retried tap convert once.
  Future<({int coins, int amountCents})> convert({
    required int amountCents,
    required String key,
  }) async {
    final json =
        await _api.post('/me/coins/convert', {
              'amount_cents': amountCents,
              'key': key,
            })
            as Map<String, dynamic>;
    final c = (json['converted'] as Map?) ?? const {};
    return (
      coins: (c['coins'] as num?)?.toInt() ?? 0,
      amountCents: (c['amount_cents'] as num?)?.toInt() ?? 0,
    );
  }

  Future<List<ListingBoost>> boosts() async {
    final json = await _api.get('/me/coins/boosts') as Map<String, dynamic>;
    return [
      for (final b in (json['items'] as List? ?? const []))
        if (b is Map) ListingBoost.fromJson(b.cast<String, dynamic>()),
    ];
  }

  Future<ListingBoost> buy({
    required String listingId,
    required String kind,
    required int days,
  }) async {
    final json =
        await _api.post('/me/coins/boosts', {
              'listing_id': listingId,
              'kind': kind,
              'days': days,
            })
            as Map<String, dynamic>;
    final c = (json['coins'] as num?)?.toInt();
    if (c != null) coins.value = c;
    return ListingBoost.fromJson(
      (json['boost'] as Map).cast<String, dynamic>(),
    );
  }

  Future<({ListingBoost boost, BoostStats stats})> boost(String id) async {
    final json = await _api.get('/me/coins/boosts/$id') as Map<String, dynamic>;
    return (
      boost: ListingBoost.fromJson(
        (json['boost'] as Map).cast<String, dynamic>(),
      ),
      stats: BoostStats.fromJson(
        ((json['stats'] as Map?) ?? const {}).cast<String, dynamic>(),
      ),
    );
  }

  Future<void> pause(String id) => _api.post('/me/coins/boosts/$id/pause');
  Future<void> resume(String id) => _api.post('/me/coins/boosts/$id/resume');

  Future<void> extend(String id, int days) async {
    final json =
        await _api.post('/me/coins/boosts/$id/extend', {'days': days})
            as Map<String, dynamic>;
    final c = (json['coins'] as num?)?.toInt();
    if (c != null) coins.value = c;
  }

  /// The home Featured row. Never throws: a paid row must not break home.
  Future<List<Listing>> featured({double? lat, double? lng}) async {
    try {
      final json =
          await _api.get(
                '/boosts/featured',
                query: {if (lat != null && lng != null) 'near': '$lat,$lng'},
              )
              as Map<String, dynamic>;
      return [
        for (final m in (json['items'] as List? ?? const []))
          if (m is Map) Listing.fromJson(m.cast<String, dynamic>()),
      ];
    } catch (_) {
      return const [];
    }
  }
}
