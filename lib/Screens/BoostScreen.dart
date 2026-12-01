import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../Components/image_placeholder.dart';
import '../Components/safe_bottom.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/coins.dart';
import '../api/models.dart';
import '../api/repositories.dart';
import '../l10n/l10n.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';
import 'BoostResultsScreen.dart';
import 'TopUpScreen.dart';

/// Spend coins to show a listing to more buyers.
///
/// Where (Top of search, Home feature, Highlight) and how long, with the cost,
/// a range of extra views and the coins left after. Short of coins, the button
/// becomes "Top up" and comes back here with the new balance. Boosting a
/// listing that already has a boost of that kind adds days to it.
class BoostScreen extends StatefulWidget {
  const BoostScreen({super.key, this.listing});

  /// The listing to boost. Null asks the seller to pick one of theirs.
  final Listing? listing;

  @override
  State<BoostScreen> createState() => _BoostScreenState();
}

class _BoostScreenState extends State<BoostScreen> {
  CoinWallet? _wallet;
  List<ListingBoost> _boosts = const [];
  Listing? _listing;
  bool _loading = true;
  String? _loadError;

  String _kind = 'top_search';
  int _dayIndex = 1;
  bool _buying = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _listing = widget.listing;
    _load();
  }

  Future<void> _load() async {
    try {
      final results = await Future.wait([
        CoinsRepository.instance.wallet(),
        CoinsRepository.instance.boosts(),
      ]);
      if (!mounted) return;
      final w = results[0] as CoinWallet;
      setState(() {
        _wallet = w;
        _boosts = results[1] as List<ListingBoost>;
        _loading = false;
        _loadError = null;
        if (_dayIndex >= w.config.durations.length) _dayIndex = 0;
      });
      if (_listing == null) _pickListing();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = e is ApiException
            ? e.message
            : context.l10n.walletLoadError;
      });
    }
  }

  Future<void> _pickListing() async {
    final me = AuthService.instance.userId;
    if (me == null) return;
    final picked = await showModalBottomSheet<Listing>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _MyListingsSheet(sellerId: me),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() => _listing = picked);
    } else if (_listing == null) {
      Navigator.pop(context);
    }
  }

  int get _days => _wallet!.config.durations[_dayIndex];
  int get _cost => (_wallet!.config.coinsPerDay[_kind] ?? 0) * _days;

  ListingBoost? get _existing {
    final l = _listing;
    if (l == null) return null;
    for (final b in _boosts) {
      if (b.listingId == l.id && b.kind == _kind && (b.isLive || b.isPaused))
        return b;
    }
    return null;
  }

  Future<void> _topUp() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const TopUpScreen()),
    );
    if (added == true && mounted) {
      setState(() => _loading = true);
      await _load();
    }
  }

  Future<void> _buy() async {
    final l = _listing;
    if (l == null || _buying) return;
    final l10n = context.l10n;
    setState(() {
      _buying = true;
      _error = null;
    });
    try {
      final b = await CoinsRepository.instance.buy(
        listingId: l.id,
        kind: _kind,
        days: _days,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => BoostResultsScreen(boostId: b.id)),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _buying = false;
        _error = switch (e.code) {
          'insufficient_coins' => null,
          'listing_not_active' => l10n.boostListingInactive,
          'coins_disabled' || 'coins_unavailable' => l10n.boostUnavailable,
          _ => e.message,
        };
      });
      if (e.code == 'insufficient_coins') await _load();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _buying = false;
        _error = l10n.walletErrorGeneric;
      });
    }
  }

  String _kindName(String k) {
    final l10n = context.l10n;
    return switch (k) {
      'home_feature' => l10n.boostKindHome,
      'highlight' => l10n.boostKindHighlight,
      _ => l10n.boostKindTopSearch,
    };
  }

  String _kindDesc(String k) {
    final l10n = context.l10n;
    return switch (k) {
      'home_feature' => l10n.boostKindHomeDesc,
      'highlight' => l10n.boostKindHighlightDesc,
      _ => l10n.boostKindTopSearchDesc,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final w = _wallet;
    final enough = w != null && _cost <= w.coins;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.boostTitle)),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _loadError != null || w == null
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _loadError ?? l10n.walletLoadError,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {
                        setState(() => _loading = true);
                        _load();
                      },
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              )
            : !w.enabled
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l10n.boostUnavailable),
                ),
              )
            : _form(context, w),
      ),
      bottomNavigationBar:
          !_loading && w != null && w.enabled && _listing != null
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  _barSide(context),
                  8,
                  _barSide(context),
                  12,
                ),
                child: FilledButton(
                  onPressed: _buying ? null : (enough ? _buy : _topUp),
                  style: FilledButton.styleFrom(
                    backgroundColor: enough
                        ? context.tokens.accentFill
                        : Theme.of(context).colorScheme.inverseSurface,
                    foregroundColor: enough
                        ? context.tokens.onAccentFill
                        : Theme.of(context).colorScheme.onInverseSurface,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: _buying
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          enough
                              ? l10n.boostBuy(_cost)
                              : l10n.boostNeedTopUp(_cost),
                        ),
                ),
              ),
            )
          : null,
    );
  }

  Widget _form(BuildContext context, CoinWallet w) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final l = _listing;
    final perDay = w.config.estViewsPerDay[_kind] ?? 0;
    final reach = perDay * _days;
    final after = w.coins - _cost;
    final kinds = [
      for (final k in boostKinds)
        if (w.config.coinsPerDay.containsKey(k)) k,
    ];

    Widget row(String k, String v, {Color? color}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              k,
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
            ),
          ),
          Text(
            v,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: color,
            ),
          ),
        ],
      ),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 8, 16, safeBottom(context, 16)),
      children: [
        if (l != null)
          Material(
            color: cs.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(color: cs.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 56,
                      height: 56,
                      child: l.imagePaths.isEmpty
                          ? const ImagePlaceholder()
                          : CachedNetworkImage(
                              imageUrl: l.primaryImageUrl,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          [
                            formatPrice(l.priceCents),
                            if ((l.city ?? '').isNotEmpty) l.city!,
                          ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: cs.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.listing == null)
                    TextButton(
                      onPressed: _pickListing,
                      style: TextButton.styleFrom(
                        foregroundColor: tokens.accentInk,
                      ),
                      child: Text(l10n.boostChange),
                    ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 18),
        Text(
          l10n.boostWhere,
          style: TextStyle(
            color: cs.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        for (final k in kinds) ...[
          Material(
            color: cs.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: k == _kind ? tokens.accentInk : cs.outlineVariant,
                width: k == _kind ? 2 : 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => setState(() => _kind = k),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _kindName(k),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _kindDesc(k),
                            style: TextStyle(
                              color: cs.onSurfaceVariant,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.boostPerDay(w.config.coinsPerDay[k] ?? 0),
                      style: TextStyle(
                        color: tokens.accentInk,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 10),
        Text(
          l10n.boostHowLong,
          style: TextStyle(
            color: cs.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < w.config.durations.length; i++) ...[
              Expanded(
                child: ChoiceChip(
                  label: SizedBox(
                    width: double.infinity,
                    child: Text(
                      l10n.boostDays(w.config.durations[i]),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  selected: i == _dayIndex,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _dayIndex = i),
                  selectedColor: tokens.accentFill,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: i == _dayIndex ? tokens.onAccentFill : cs.onSurface,
                  ),
                  shape: const StadiumBorder(),
                ),
              ),
              if (i < w.config.durations.length - 1) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: cs.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              if (reach > 0)
                row(
                  l10n.boostEstViews,
                  '${(reach * 0.8).round()}–${(reach * 1.3).round()}',
                ),
              row(
                l10n.boostShownTo,
                (l?.city ?? '').isNotEmpty && _kind != 'highlight'
                    ? l10n.boostShownToCity(l!.city!)
                    : l10n.boostShownToAll,
              ),
              row(
                l10n.boostCoinsAfter,
                after >= 0 ? l10n.coinsCount(after) : l10n.boostShortBy(-after),
                color: after >= 0 ? null : cs.error,
              ),
            ],
          ),
        ),
        if (_existing != null) ...[
          const SizedBox(height: 10),
          Text(
            l10n.boostExtends,
            style: TextStyle(
              color: tokens.accentInk,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Text(
          l10n.boostFinePrint,
          style: TextStyle(
            color: cs.onSurfaceVariant,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: TextStyle(color: cs.error)),
        ],
      ],
    );
  }
}

/// The seller's live listings, to choose which one to boost.
class _MyListingsSheet extends StatefulWidget {
  const _MyListingsSheet({required this.sellerId});
  final String sellerId;

  @override
  State<_MyListingsSheet> createState() => _MyListingsSheetState();
}

class _MyListingsSheetState extends State<_MyListingsSheet> {
  List<Listing>? _items;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    ListingsRepository.instance
        .sellerListings(widget.sellerId, status: 'active')
        .then((v) {
          if (mounted) setState(() => _items = v);
        })
        .catchError((_) {
          if (mounted) setState(() => _failed = true);
        });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final items = _items;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              l10n.boostPickListing,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: _failed
                ? Center(child: Text(l10n.walletLoadError))
                : items == null
                ? const Center(child: CircularProgressIndicator())
                : items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.boostNoListings,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.only(bottom: safeBottom(context)),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final l = items[i];
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: l.imagePaths.isEmpty
                                ? const ImagePlaceholder()
                                : CachedNetworkImage(
                                    imageUrl: l.primaryImageUrl,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        title: Text(
                          l.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          formatPrice(l.priceCents),
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                        onTap: () => Navigator.pop(context, l),
                      );
                    },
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
