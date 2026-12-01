import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../Components/safe_bottom.dart';
import '../api/api_client.dart';
import '../api/coins.dart';
import '../api/models.dart';
import '../l10n/l10n.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';
import 'TopUpScreen.dart';

/// How a boost is doing, and pausing or extending it.
///
/// Every number is one the server counts: views by real people (the seller
/// and crawlers never count), chats opened and orders placed during the boost.
/// "× usual" compares with the seven days before it started.
class BoostResultsScreen extends StatefulWidget {
  const BoostResultsScreen({super.key, required this.boostId});
  final String boostId;

  @override
  State<BoostResultsScreen> createState() => _BoostResultsScreenState();
}

class _BoostResultsScreenState extends State<BoostResultsScreen> {
  ListingBoost? _boost;
  BoostStats? _stats;
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final r = await CoinsRepository.instance.boost(widget.boostId);
      if (!mounted) return;
      setState(() {
        _boost = r.boost;
        _stats = r.stats;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e is ApiException ? e.message : context.l10n.walletLoadError;
      });
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      await _load();
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.code == 'boost_ended'
                  ? context.l10n.boostEnded
                  : e.code == 'listing_not_active'
                  ? context.l10n.boostListingInactive
                  : e.message,
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _extend() async {
    final b = _boost!;
    final w = await CoinsRepository.instance.wallet().catchError(
      (_) => const CoinWallet(enabled: false, coins: 0, earningsCents: 0),
    );
    if (!mounted) return;
    final days = await showModalBottomSheet<int>(
      context: context,
      useSafeArea: true,
      builder: (_) => _ExtendSheet(wallet: w, kind: b.kind),
    );
    if (days == null || !mounted) return;
    final cost = (w.config.coinsPerDay[b.kind] ?? 0) * days;
    if (cost > w.coins) {
      final added = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => const TopUpScreen()),
      );
      if (added != true || !mounted) return;
    }
    await _run(() => CoinsRepository.instance.extend(b.id, days));
  }

  String _kindName(String k) {
    final l10n = context.l10n;
    return switch (k) {
      'home_feature' => l10n.boostKindHome,
      'highlight' => l10n.boostKindHighlight,
      _ => l10n.boostKindTopSearch,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final b = _boost;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.boostResultsTitle)),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : b == null
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_error ?? l10n.walletLoadError),
                    const SizedBox(height: 12),
                    OutlinedButton(onPressed: _load, child: Text(l10n.retry)),
                  ],
                ),
              )
            : RefreshIndicator(
                onRefresh: _load,
                child: _body(context, b, _stats ?? const BoostStats()),
              ),
      ),
      bottomNavigationBar: b != null && (b.isLive || b.isPaused)
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  _barSide(context),
                  8,
                  _barSide(context),
                  12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _busy
                            ? null
                            : () => _run(
                                () => b.isPaused
                                    ? CoinsRepository.instance.resume(b.id)
                                    : CoinsRepository.instance.pause(b.id),
                              ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          b.isPaused ? l10n.boostResume : l10n.boostPause,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: _busy ? null : _extend,
                        style: FilledButton.styleFrom(
                          backgroundColor: context.tokens.accentFill,
                          foregroundColor: context.tokens.onAccentFill,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        child: Text(l10n.boostExtend),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }

  Widget _body(BuildContext context, ListingBoost b, BoostStats s) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toString();
    final dot = b.isLive ? tokens.accentInk : cs.onSurfaceVariant;
    final status = b.isLive
        ? l10n.boostStateLive
        : b.isPaused
        ? l10n.boostStatePaused
        : l10n.boostStateEnded;

    final start = b.startsAt?.toLocal();
    final end = b.endsAt?.toLocal();
    final now = DateTime.now();
    final total = b.days < 1 ? 1 : b.days;
    final elapsedDays = start == null ? 0 : now.difference(start).inHours / 24;
    final day = elapsedDays.floor().clamp(0, total - 1) + 1;
    final progress = !b.isLive && !b.isPaused
        ? 1.0
        : (elapsedDays / total).clamp(0.0, 1.0);

    final usual = s.usualViewsPerDay;
    final boostedDays = s.perDay.where((d) => d.boosted).length;
    final perDayDuring = boostedDays == 0 ? 0 : s.views / boostedDays;
    final times = usual > 0 && perDayDuring > 0 ? (perDayDuring / usual) : null;

    Widget stat(String v, String k, String? d) => Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: cs.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              v,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            Text(k, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text(
              d ?? ' ',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: tokens.accentInk,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );

    final maxViews = s.perDay.fold<int>(1, (m, d) => d.views > m ? d.views : m);
    final bars = s.perDay.length > 14
        ? s.perDay.sublist(s.perDay.length - 14)
        : s.perDay;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 8, 16, safeBottom(context, 16)),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surfaceContainer,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: dot,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    status,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: dot,
                    ),
                  ),
                  const Spacer(),
                  Flexible(
                    child: Text(
                      '${_kindName(b.kind)} · ${l10n.boostDays(b.days)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                b.listingTitle ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: cs.surfaceContainerHighest,
                  color: tokens.accentFill,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                [
                  if (b.isLive || b.isPaused) l10n.boostDayOf(day, total),
                  if (end != null)
                    l10n.boostEndsOn(
                      DateFormat('EEE d MMM, HH:mm', locale).format(end),
                    ),
                  if (b.coinsRefunded > 0) l10n.boostRefunded(b.coinsRefunded),
                ].join(' · '),
                style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            stat(
              '${s.views}',
              l10n.boostStatViews,
              times == null
                  ? null
                  : l10n.boostVsUsual(
                      NumberFormat('0.#', locale).format(times),
                    ),
            ),
            const SizedBox(width: 8),
            stat('${s.chats}', l10n.boostStatChats, null),
            const SizedBox(width: 8),
            stat(
              '${s.orders}',
              l10n.boostStatOrders,
              s.ordersCents > 0 ? formatPrice(s.ordersCents) : null,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surfaceContainer,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cs.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.boostViewsPerDay,
                style: TextStyle(
                  fontSize: 13,
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final d in bars)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Tooltip(
                            message: '${d.views}',
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  height: 4 + 86 * d.views / maxViews,
                                  decoration: BoxDecoration(
                                    color: d.boosted
                                        ? tokens.accentFill
                                        : cs.outlineVariant,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(6),
                                      bottom: Radius.circular(2),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  DateFormat(
                                    'E',
                                    locale,
                                  ).format(d.day).substring(0, 1).toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: cs.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.boostViewsNote,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ExtendSheet extends StatefulWidget {
  const _ExtendSheet({required this.wallet, required this.kind});
  final CoinWallet wallet;
  final String kind;

  @override
  State<_ExtendSheet> createState() => _ExtendSheetState();
}

class _ExtendSheetState extends State<_ExtendSheet> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tokens = context.tokens;
    final cs = Theme.of(context).colorScheme;
    final ds = widget.wallet.config.durations;
    final per = widget.wallet.config.coinsPerDay[widget.kind] ?? 0;
    final cost = ds.isEmpty ? 0 : per * ds[_i];
    final enough = cost <= widget.wallet.coins;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, safeBottom(context, 16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.boostExtendTitle,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < ds.length; i++)
                ChoiceChip(
                  label: Text(l10n.boostDays(ds[i])),
                  selected: i == _i,
                  showCheckmark: false,
                  selectedColor: tokens.accentFill,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: i == _i ? tokens.onAccentFill : cs.onSurface,
                  ),
                  onSelected: (_) => setState(() => _i = i),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${l10n.boostCoinsAfter}: ${enough ? l10n.coinsCount(widget.wallet.coins - cost) : l10n.boostShortBy(cost - widget.wallet.coins)}',
            style: TextStyle(color: enough ? cs.onSurfaceVariant : cs.error),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: tokens.accentFill,
              foregroundColor: tokens.onAccentFill,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: ds.isEmpty ? null : () => Navigator.pop(context, ds[_i]),
            child: Text(
              enough ? l10n.boostBuy(cost) : l10n.boostNeedTopUp(cost),
            ),
          ),
        ],
      ),
    );
  }
}

/// The bottom button lines up with the form above it on wide screens.
double _barSide(BuildContext context) {
  final w = MediaQuery.sizeOf(context).width;
  return w > Breakpoints.form + 32 ? (w - Breakpoints.form) / 2 : 16;
}
