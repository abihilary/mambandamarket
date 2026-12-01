import 'package:flutter/material.dart';

import '../Components/safe_bottom.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/coins.dart';
import '../api/models.dart';
import '../api/remote_config.dart';
import '../api/user_wallet.dart';
import '../l10n/l10n.dart';
import 'BoostResultsScreen.dart';
import 'BoostScreen.dart';
import 'TopUpScreen.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';

/// What inviting friends has earned, and taking it out.
///
/// The balance is the sum of the ledger on the server, never a number kept
/// here. A withdrawal is a request: Mambanda sends the money to MTN MoMo or
/// Orange Money by hand and the app hears back by push either way.
class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  PersonalWalletSummary? _summary;

  /// The coins pocket, only when the server has coins switched on. Null keeps
  /// this screen exactly as it was before coins existed.
  CoinWallet? _coins;
  List<ListingBoost> _boosts = const [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final s = await UserWalletRepository.instance.summary();
      final coins = await _loadCoins();
      if (!mounted) return;
      setState(() {
        _summary = s;
        _coins = coins?.wallet;
        _boosts = coins?.boosts ?? const [];
        _loading = false;
        _failed = false;
      });
    } catch (_) {
      if (!mounted) return;
      // The wallet is never read from the device, so a failure is said out
      // loud. A balance already on screen (this visit's own) stays there.
      if (_summary != null) {
        setState(() {
          _loading = false;
          _failed = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.walletLoadError)),
        );
        return;
      }
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  /// Coins never block the earnings view: an old server or a hiccup just
  /// leaves the coins card off.
  Future<({CoinWallet wallet, List<ListingBoost> boosts})?> _loadCoins() async {
    if (!RemoteConfig.instance.coinsEnabled) return null;
    try {
      final w = await CoinsRepository.instance.wallet();
      if (!w.enabled) return null;
      final b = await CoinsRepository.instance.boosts().catchError((_) => <ListingBoost>[]);
      return (wallet: w, boosts: b);
    } catch (_) {
      return null;
    }
  }

  String _coinLabel(String kind) {
    final l10n = context.l10n;
    return switch (kind) {
      'topup' => l10n.coinsEntryTopup,
      'boost_spend' => l10n.coinsEntryBoost,
      'refund' => l10n.coinsEntryRefund,
      'convert' => l10n.coinsEntryConvert,
      'bonus' => l10n.coinsEntryBonus,
      _ => l10n.coinsEntryAdjust,
    };
  }

  Future<void> _reload() async {
    setState(() => _loading = true);
    await _load();
  }

  Future<void> _topUp() async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const TopUpScreen()),
    );
    if (ok == true && mounted) await _reload();
  }

  Future<void> _boost() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BoostScreen()),
    );
    if (mounted) await _reload();
  }

  Future<void> _openBoost(ListingBoost b) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BoostResultsScreen(boostId: b.id)),
    );
    if (mounted) await _reload();
  }

  Future<void> _convert(CoinWallet w) async {
    final got = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ConvertSheet(wallet: w),
    );
    if (got != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.convertDone(got)),
          backgroundColor: AppColors.success,
        ),
      );
      await _reload();
    }
  }

  String _entryLabel(String kind) {
    final l10n = context.l10n;
    return switch (kind) {
      'referral_reward' => l10n.walletEntryReward,
      'referral_milestone' => l10n.walletEntryMilestone,
      'referral_commission' => l10n.walletEntryCommission,
      'withdrawal' => l10n.walletEntryWithdrawal,
      'withdrawal_reversal' => l10n.walletEntryReversal,
      'convert_to_coins' => l10n.earningsEntryConvert,
      _ => l10n.walletEntryAdjustment,
    };
  }

  String _method(String m) => m == 'orange_money' ? 'Orange Money' : 'MTN MoMo';

  Future<void> _openWithdraw(PersonalWalletSummary s) async {
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _WithdrawSheet(summary: s),
    );
    if (sent == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.walletWithdrawDone),
          backgroundColor: AppColors.success,
        ),
      );
      setState(() => _loading = true);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final s = _summary;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.walletTitle)),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: RefreshIndicator(
        onRefresh: _load,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  16,
                  16,
                  safeBottom(context, 16),
                ),
                children: [
                  if (_failed || s == null) ...[
                    const SizedBox(height: 48),
                    Center(
                      child: Text(
                        l10n.walletLoadError,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: OutlinedButton(
                        onPressed: _load,
                        child: Text(l10n.retry),
                      ),
                    ),
                  ] else ...[
                    if (_coins != null) ...[
                      _CoinsCard(
                        wallet: _coins!,
                        onTopUp: _topUp,
                        onBoost: _boost,
                      ),
                      const SizedBox(height: 12),
                    ],
                    // Balance.
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: tokens.accentFill,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _coins != null
                                ? l10n.earningsTitle
                                : l10n.walletBalance,
                            style: TextStyle(
                              color: tokens.onAccentFill.withValues(
                                alpha: 0.75,
                              ),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            formatPrice(s.balanceCents),
                            style: TextStyle(
                              color: tokens.onAccentFill,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: tokens.onAccentFill,
                                foregroundColor: tokens.accentFill,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              onPressed: s.canWithdraw
                                  ? () => _openWithdraw(s)
                                  : null,
                              child: Text(l10n.walletWithdraw),
                            ),
                          ),
                          if (_coins != null &&
                              _coins!.config.coinsFor(s.balanceCents) > 0) ...[
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: tokens.onAccentFill,
                                  side: BorderSide(
                                    color: tokens.onAccentFill.withValues(
                                      alpha: 0.4,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                ),
                                onPressed: () => _convert(_coins!),
                                icon: const Icon(Icons.bolt, size: 18),
                                label: Text(l10n.earningsToCoins),
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Text(
                            l10n.walletMinimum(
                              formatPrice(s.minWithdrawalCents),
                            ),
                            style: TextStyle(
                              color: tokens.onAccentFill.withValues(
                                alpha: 0.75,
                              ),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      s.rewardCents > 0
                          ? l10n.walletRewardExplainer(
                              formatPrice(s.rewardCents),
                            )
                          : l10n.walletRewardOff,
                      style: TextStyle(
                        color: cs.onSurfaceVariant,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),

                    if (_coins != null) ...[
                      const SizedBox(height: 24),
                      Text(
                        l10n.coinsMyBoosts(
                          _boosts.where((b) => b.state != 'ended').length,
                        ),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_boosts.isEmpty)
                        Text(
                          l10n.boostNone,
                          style: TextStyle(color: cs.onSurfaceVariant),
                        )
                      else
                        for (final b in _boosts.take(5))
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            onTap: () => _openBoost(b),
                            leading: Icon(
                              b.state == 'live'
                                  ? Icons.bolt
                                  : b.state == 'paused'
                                  ? Icons.pause_circle_outline
                                  : Icons.history,
                              color: b.state == 'live'
                                  ? AppColors.success
                                  : cs.onSurfaceVariant,
                            ),
                            title: Text(
                              b.listingTitle ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '${switch (b.kind) {
                                'home_feature' => l10n.boostKindHome,
                                'highlight' => l10n.boostKindHighlight,
                                _ => l10n.boostKindTopSearch,
                              }} · ${switch (b.state) {
                                'live' => l10n.boostStateLive,
                                'paused' => l10n.boostStatePaused,
                                _ => l10n.boostStateEnded,
                              }}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                      if (_coins!.activity.any((a) => a.isCoins)) ...[
                        const SizedBox(height: 24),
                        Text(
                          '${l10n.walletRecent} · ${l10n.coinsTitle}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        for (final a in _coins!.activity
                            .where((a) => a.isCoins)
                            .take(10))
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(_coinLabel(a.kind)),
                            subtitle: a.createdAt == null
                                ? null
                                : Text(
                                    MaterialLocalizations.of(
                                      context,
                                    ).formatMediumDate(a.createdAt!.toLocal()),
                                  ),
                            trailing: Text(
                              '${a.amount >= 0 ? '+' : '−'}${l10n.coinsCount(a.amount.abs())}',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: a.amount >= 0
                                    ? AppColors.success
                                    : cs.onSurface,
                              ),
                            ),
                          ),
                      ],
                    ],

                    if (s.withdrawals.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      Text(
                        l10n.walletWithdrawals,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final w in s.withdrawals)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            w.status == 'paid'
                                ? Icons.check_circle_outline
                                : w.status == 'rejected'
                                ? Icons.undo
                                : Icons.schedule,
                            color: w.status == 'paid'
                                ? AppColors.success
                                : w.status == 'rejected'
                                ? cs.error
                                : cs.onSurfaceVariant,
                          ),
                          title: Text(
                            '${formatPrice(w.amountCents)} · ${_method(w.method)} ${w.msisdn}',
                          ),
                          subtitle: Text(switch (w.status) {
                            'paid' =>
                              w.providerRef == null
                                  ? l10n.walletStatusPaid
                                  : '${l10n.walletStatusPaid} · ${w.providerRef}',
                            'rejected' =>
                              w.note == null
                                  ? l10n.walletStatusRejected
                                  : '${l10n.walletStatusRejected} · ${w.note}',
                            _ => l10n.walletStatusRequested,
                          }),
                        ),
                    ],

                    const SizedBox(height: 24),
                    Text(
                      l10n.walletHistory,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (s.entries.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          l10n.walletEmpty,
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      )
                    else
                      for (final e in s.entries)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(_entryLabel(e.kind)),
                          subtitle: e.createdAt == null
                              ? null
                              : Text(
                                  MaterialLocalizations.of(
                                    context,
                                  ).formatMediumDate(e.createdAt!.toLocal()),
                                ),
                          trailing: Text(
                            '${e.amountCents >= 0 ? '+' : '−'}${formatPrice(e.amountCents.abs())}',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: e.amountCents >= 0
                                  ? AppColors.success
                                  : cs.onSurface,
                            ),
                          ),
                        ),
                  ],
                ],
              ),
      ),
      ),
    );
  }
}

class _WithdrawSheet extends StatefulWidget {
  final PersonalWalletSummary summary;
  const _WithdrawSheet({required this.summary});

  @override
  State<_WithdrawSheet> createState() => _WithdrawSheetState();
}

class _WithdrawSheetState extends State<_WithdrawSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amount = TextEditingController(
    text: widget.summary.balanceCents.toString(),
  );
  late final TextEditingController _number = TextEditingController(
    text: AuthService.instance.me.value?.profile?.phone ?? '',
  );
  String _method = 'mtn_momo';
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    _number.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_formKey.currentState!.validate() || _sending) return;
    final l10n = context.l10n;
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await UserWalletRepository.instance.withdraw(
        amountCents: int.parse(_amount.text.trim()),
        method: _method,
        msisdn: _number.text.trim(),
      );
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      setState(() {
        _sending = false;
        _error = switch (e.code) {
          'below_minimum' => l10n.walletErrorMinimum(
            formatPrice(widget.summary.minWithdrawalCents),
          ),
          'insufficient_balance' => l10n.walletErrorBalance,
          'invalid_msisdn' => l10n.walletErrorNumber,
          _ => e.message,
        };
      });
    } catch (_) {
      setState(() {
        _sending = false;
        _error = l10n.walletErrorGeneric;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = widget.summary;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, safeBottom(context)),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.walletWithdraw,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.walletWithdrawHelp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'mtn_momo', label: Text('MTN MoMo')),
                ButtonSegment(
                  value: 'orange_money',
                  label: Text('Orange Money'),
                ),
              ],
              selected: {_method},
              onSelectionChanged: (v) => setState(() => _method = v.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _number,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: l10n.walletNumber,
                hintText: '677 12 34 56',
                border: border,
              ),
              validator: (v) {
                final d = (v ?? '').replaceAll(RegExp(r'[^\d]'), '');
                return d.length < 9 ? l10n.walletErrorNumber : null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amount,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.walletAmount,
                suffixText: 'FCFA',
                border: border,
              ),
              validator: (v) {
                final n = int.tryParse((v ?? '').trim());
                if (n == null || n < s.minWithdrawalCents) {
                  return l10n.walletErrorMinimum(
                    formatPrice(s.minWithdrawalCents),
                  );
                }
                if (n > s.balanceCents) return l10n.walletErrorBalance;
                return null;
              },
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _sending ? null : _send,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: _sending
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.walletWithdrawSubmit),
            ),
          ],
        ),
      ),
    );
  }
}

/// The coins pocket: spend-only, never cashed out.
class _CoinsCard extends StatelessWidget {
  final CoinWallet wallet;
  final VoidCallback onTopUp;
  final VoidCallback onBoost;
  const _CoinsCard({
    required this.wallet,
    required this.onTopUp,
    required this.onBoost,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: AppColors.lime,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.bolt, size: 18, color: AppColors.onLime),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.coinsTitle,
                style: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.coinsCount(wallet.coins),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.coinsCardHelp,
            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onTopUp,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(l10n.coinsTopUp),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onBoost,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(l10n.coinsBoostListing),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Earnings → coins at the bonus rate. One way only.
class _ConvertSheet extends StatefulWidget {
  final CoinWallet wallet;
  const _ConvertSheet({required this.wallet});

  @override
  State<_ConvertSheet> createState() => _ConvertSheetState();
}

class _ConvertSheetState extends State<_ConvertSheet> {
  late final TextEditingController _amount = TextEditingController(
    text: widget.wallet.earningsCents.toString(),
  );

  /// One key per sheet, so a double tap or a retry converts once.
  final String _key = 'cv-${DateTime.now().microsecondsSinceEpoch}';
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  int get _cents => int.tryParse(_amount.text.trim()) ?? 0;

  Future<void> _send() async {
    final l10n = context.l10n;
    final cfg = widget.wallet.config;
    final cents = _cents;
    if (cfg.coinsFor(cents) <= 0) {
      setState(
        () => _error = l10n.convertErrorMinimum(formatPrice(cfg.coinValueCents)),
      );
      return;
    }
    if (cents > widget.wallet.earningsCents) {
      setState(() => _error = l10n.walletErrorBalance);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final r = await CoinsRepository.instance.convert(
        amountCents: cents,
        key: _key,
      );
      if (mounted) Navigator.pop(context, r.coins);
    } on ApiException catch (e) {
      setState(() {
        _sending = false;
        _error = e.code == 'insufficient_balance'
            ? l10n.walletErrorBalance
            : e.message;
      });
    } catch (_) {
      setState(() {
        _sending = false;
        _error = l10n.walletErrorGeneric;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cfg = widget.wallet.config;
    final coins = cfg.coinsFor(_cents);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        safeBottom(context) + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.convertTitle,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.convertHelp('${cfg.convertBonusPercent}'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amount,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() => _error = null),
            decoration: InputDecoration(
              labelText: l10n.convertAmount,
              suffixText: 'FCFA',
              helperText: l10n.convertPreview(coins),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _sending || coins <= 0 ? null : _send,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: _sending
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.convertSubmit(coins)),
          ),
        ],
      ),
    );
  }
}
