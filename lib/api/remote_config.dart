import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_client.dart';
import 'app_info.dart';

/// Settings the server decides and the app obeys.
///
/// Some product behaviour has to be changeable without an app release — whether
/// sign-up asks what kind of account somebody wants, how much a plain buyer may
/// post. An APK takes days to reach people and reverting one takes another
/// release, so those decisions live on the server and are read from here.
///
/// Three layers, in order: whatever the API last returned, then the last values cached
/// on this device, then the compile-time defaults below. A launch with no
/// network therefore behaves exactly as the last one did rather than snapping
/// back to a default the operator may have changed months ago.
class RemoteConfig {
  RemoteConfig._();
  static final RemoteConfig instance = RemoteConfig._();

  static const _kCacheKey = 'remote_config_v1';

  /// Matches what the 0026 migration seeds, so a first launch that cannot reach
  /// the API still behaves the way production is configured rather than the way
  /// the app happened to be written.
  static const _defaults = <String, dynamic>{
    'role_selection_enabled': false,
    'default_role': 'buyer',
    'buyer_listing_limit': 3,
    // Inert: 'off' and a floor of 0 mean the app says nothing about updates.
    // Matches what 0028 seeds, so a first launch that cannot reach the API
    // never invents a gate nobody configured.
    'update_mode': 'off',
    'update_latest_build': 0,
    'update_latest_version': '',
    'update_min_supported_build': 0,
    'update_blocks_at': null,
    // Referrals (0060): what a referral pays and the smallest withdrawal, in
    // FCFA. 0 means rewards are off, and the invite screen names no amount.
    'referral_reward_cents': 0,
    'referral_min_withdrawal_cents': 1000,
    // 0088: one-off bonuses at referral counts, and a share of every
    // subscription payment a referred friend makes (0 = off; months 0 = no end).
    'referral_milestones': const <Object>[],
    'referral_subscription_percent': 0,
    'referral_subscription_months': 0,
    // Whether this platform sends If-None-Match (1.0.47). On unless the
    // server says otherwise: a switch for a CDN that mishandles 304s.
    'http_conditional': true,
    // Coins, top-ups and boosts (0097): hidden until the server says so.
    'coins_enabled': false,
  };

  /// Bumped whenever the values change, so the update gate can re-evaluate
  /// without the whole app rebuilding on a settings poll.
  final ValueNotifier<int> revision = ValueNotifier(0);

  /// Server clock minus device clock, from the last successful load.
  ///
  /// The deadline is an instant the server chose; comparing it against a phone
  /// whose date is days out — or deliberately wound back — would give that
  /// phone a different deadline from everybody else. Zero until we have heard
  /// from the server, which is the honest answer rather than a guess.
  Duration _clockSkew = Duration.zero;

  /// Now, as the server would report it.
  DateTime get serverNow => DateTime.now().toUtc().add(_clockSkew);

  Map<String, dynamic> _values = Map.of(_defaults);

  /// Whether sign-up asks the user to choose an account type. When false the
  /// step is skipped entirely and [defaultSignupRole] is applied silently.
  bool get roleSelectionEnabled =>
      _values['role_selection_enabled'] as bool? ?? false;

  /// The role given to a new account when the question is not asked.
  String get defaultSignupRole =>
      _values['default_role'] as String? ?? 'buyer';

  /// How many listings an account with no subscription may have. Advisory only
  /// — the server enforces the real limit — but it keeps the app from offering
  /// a form that is going to be rejected.
  int get buyerListingLimit => _values['buyer_listing_limit'] as int? ?? 3;

  /// What one referral credits to the inviter's wallet, in FCFA. 0 = off.
  int get referralRewardCents =>
      (_values['referral_reward_cents'] as num?)?.toInt() ?? 0;

  /// One-off bonuses by referral count, smallest count first.
  List<({int count, int bonusCents})> get referralMilestones {
    final raw = _values['referral_milestones'];
    if (raw is! List) return const [];
    final out = <({int count, int bonusCents})>[
      for (final m in raw)
        if (m is Map &&
            (m['count'] as num?) != null &&
            (m['bonus_cents'] as num?) != null &&
            (m['bonus_cents'] as num) > 0)
          (count: (m['count'] as num).toInt(), bonusCents: (m['bonus_cents'] as num).toInt()),
    ]..sort((a, b) => a.count.compareTo(b.count));
    return out;
  }

  /// Share of a referred friend's subscription payments, in percent. 0 = off.
  num get referralSubscriptionPercent =>
      (_values['referral_subscription_percent'] as num?) ?? 0;

  /// For how many months after the friend's first payment. 0 = no end.
  int get referralSubscriptionMonths =>
      (_values['referral_subscription_months'] as num?)?.toInt() ?? 0;

  /// The smallest withdrawal, in FCFA.
  int get referralMinWithdrawalCents =>
      (_values['referral_min_withdrawal_cents'] as num?)?.toInt() ?? 1000;

  /// Whether reads on this platform may revalidate with If-None-Match.
  /// Read from `app_settings` through /config, so it can be switched off
  /// without a release.
  bool get conditionalRequests => _values['http_conditional'] as bool? ?? true;

  /// Whether coins, top-ups and boosts are switched on. Off hides every way
  /// in (the Coins card, "Boost" on a listing); the server refuses them anyway.
  bool get coinsEnabled => _values['coins_enabled'] as bool? ?? false;

  /// For the splash screen: the values saved on this device right away, and
  /// the network in the background. Only a first launch, with nothing saved,
  /// waits for the network, and then for six seconds at most.
  Future<void> loadFast() async {
    final hadCache = await _readCache();
    if (hadCache) {
      unawaited(load());
      return;
    }
    try {
      await load().timeout(const Duration(seconds: 6));
    } catch (_) {
      // The compile-time defaults stand; load() finishes on its own.
    }
  }

  /// Load the cache, then refresh from the API.
  ///
  /// Never throws, but does wait for the network (bounded by the client's
  /// timeout). [loadFast] is the one that never blocks startup on it: a
  /// marketplace that will not open because a settings endpoint is slow is
  /// worse than one running on yesterday's settings.
  Future<void> load() async {
    await _readCache();
    try {
      final json = await ApiClient.instance.get('/config') as Map<String, dynamic>;
      final signup = (json['signup'] as Map?)?.cast<String, dynamic>() ?? {};
      final limits = (json['limits'] as Map?)?.cast<String, dynamic>() ?? {};
      final update = (json['update'] as Map?)?.cast<String, dynamic>() ?? {};
      final referral =
          (json['referral'] as Map?)?.cast<String, dynamic>() ?? {};
      final conditional =
          ((json['http'] as Map?)?['conditional'] as Map?)?.cast<String, dynamic>() ?? {};
      final coins = (json['coins'] as Map?)?.cast<String, dynamic>() ?? {};

      final serverTime = DateTime.tryParse(json['server_time'] as String? ?? '');
      if (serverTime != null) {
        _clockSkew = serverTime.toUtc().difference(DateTime.now().toUtc());
      }

      _values = {
        'role_selection_enabled':
            signup['role_selection_enabled'] as bool? ?? _defaults['role_selection_enabled'],
        'default_role': signup['default_role'] as String? ?? _defaults['default_role'],
        'buyer_listing_limit':
            (limits['buyer_listing_limit'] as num?)?.toInt() ?? _defaults['buyer_listing_limit'],
        'update_mode': update['mode'] as String? ?? _defaults['update_mode'],
        'update_latest_build':
            (update['latest_build'] as num?)?.toInt() ?? _defaults['update_latest_build'],
        'update_latest_version':
            update['latest_version'] as String? ?? _defaults['update_latest_version'],
        'update_min_supported_build': (update['min_supported_build'] as num?)?.toInt() ??
            _defaults['update_min_supported_build'],
        'update_blocks_at': update['blocks_at'] as String?,
        'referral_reward_cents':
            (referral['reward_cents'] as num?)?.toInt() ??
            _defaults['referral_reward_cents'],
        'referral_min_withdrawal_cents':
            (referral['min_withdrawal_cents'] as num?)?.toInt() ??
            _defaults['referral_min_withdrawal_cents'],
        'referral_milestones': referral['milestones'] is List
            ? referral['milestones'] as List
            : _defaults['referral_milestones'],
        'referral_subscription_percent':
            (referral['subscription_percent'] as num?) ??
            _defaults['referral_subscription_percent'],
        'referral_subscription_months':
            (referral['subscription_months'] as num?)?.toInt() ??
            _defaults['referral_subscription_months'],
        'http_conditional': conditional[AppInfo.platform] is bool
            ? conditional[AppInfo.platform] as bool
            : _defaults['http_conditional'],
        'coins_enabled': coins['enabled'] as bool? ?? _defaults['coins_enabled'],
      };
      revision.value++;
      await _writeCache();
    } catch (_) {
      // Offline, or the endpoint is unhappy. Whatever _readCache found stands.
    }
  }

  /// off | notify | block. Anything unrecognised is treated as 'off': a value
  /// this build does not understand must not be allowed to mean "stop".
  String get updateMode {
    final mode = _values['update_mode'] as String? ?? 'off';
    return const {'off', 'notify', 'block'}.contains(mode) ? mode : 'off';
  }

  int get latestBuild => (_values['update_latest_build'] as num?)?.toInt() ?? 0;

  String get latestVersion => _values['update_latest_version'] as String? ?? '';

  /// Builds below this are on notice. 0 means none are.
  int get minSupportedBuild =>
      (_values['update_min_supported_build'] as num?)?.toInt() ?? 0;

  /// When a build below the floor stops working, or null for "warn only".
  DateTime? get blocksAt {
    final raw = _values['update_blocks_at'] as String?;
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw)?.toUtc();
  }

  static const _kSnoozeBuild = 'update_snoozed_build';
  static const _kSnoozeAt = 'update_snoozed_at';

  /// The build the user last said "Later" to, and when.
  ///
  /// Device clock, not server clock: this suppresses a nag, it does not enforce
  /// a deadline, so a phone with the wrong date only nags itself a little
  /// early or late.
  Future<({int? build, DateTime? at})> readSnooze() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final build = prefs.getInt(_kSnoozeBuild);
      final at = DateTime.tryParse(prefs.getString(_kSnoozeAt) ?? '');
      return (build: build, at: at?.toUtc());
    } catch (_) {
      return (build: null, at: null);
    }
  }

  /// Remember "Later" for [build]. A newer latest_build makes it moot without
  /// anything having to clear it.
  Future<void> snoozeBuild(int build) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_kSnoozeBuild, build);
      await prefs.setString(_kSnoozeAt, DateTime.now().toUtc().toIso8601String());
    } catch (_) {
      // Storage unavailable — the in-session guard still holds until relaunch.
    }
  }

  /// True when a saved copy was found.
  Future<bool> _readCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_kCacheKey);
      if (raw == null) return false;
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        _values = {..._defaults, ...decoded.cast<String, dynamic>()};
        return true;
      }
    } catch (_) {
      // A corrupt or unavailable cache is not worth failing a launch over.
    }
    return false;
  }

  Future<void> _writeCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kCacheKey, jsonEncode(_values));
    } catch (_) {
      // Storage unavailable — the values still apply for this session.
    }
  }
}
