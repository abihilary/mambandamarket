import 'package:flutter/material.dart';

import '../api/api_client.dart';
import '../api/models.dart' as api;
import '../api/repositories.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/breakpoints.dart';
import 'WithdrawScreen.dart';

/// The seller's money, as the prototype's Sales screen: what can be withdrawn
/// now, what is held while orders travel, and every order's gross − fee = net.
///
/// Every figure comes from GET /wallet/sales; nothing is added up here.
class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  String _range = 'month';
  api.SalesSummary? _sales;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = _sales == null;
      _error = null;
    });
    try {
      final s = await WalletRepository.instance.sales(range: _range);
      if (!mounted) return;
      setState(() {
        _sales = s;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.salesLoadError;
        _loading = false;
      });
    }
  }

  String _n(int cents) => api
      .formatPrice(cents, currency: 'XAF')
      .replaceAll(RegExp(r'\s*FCFA'), '');

  Future<void> _withdraw() async {
    final sales = _sales;
    if (sales == null) return;
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => WithdrawScreen(sales: sales)),
    );
    if (changed == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final sales = _sales;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (sales != null && sales.companyName.isNotEmpty)
              Text(
                sales.companyName,
                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
              ),
            Text(
              l10n.salesTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              segments: [
                ButtonSegment(value: 'week', label: Text(l10n.salesRangeWeek)),
                ButtonSegment(
                  value: 'month',
                  label: Text(l10n.salesRangeMonth),
                ),
                ButtonSegment(value: 'all', label: Text(l10n.salesRangeAll)),
              ],
              selected: {_range},
              onSelectionChanged: (v) {
                setState(() => _range = v.first);
                _load();
              },
            ),
          ),
        ],
      ),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : sales == null
              ? _errorState(l10n)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _tile(
                              label: l10n.salesAvailable,
                              amount: _n(sales.availableCents),
                              hint: l10n.salesAvailableHint,
                              filled: true,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _tile(
                              label: l10n.salesHeld,
                              amount: _n(sales.heldCents),
                              hint: l10n.salesHeldHint(sales.heldOrders),
                              filled: false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: sales.availableCents > 0 ? _withdraw : null,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        icon: const Icon(Icons.call_made),
                        label: Text(
                          l10n.salesWithdrawCta,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _error!,
                          style: const TextStyle(color: AppColors.danger),
                        ),
                      ],
                      const SizedBox(height: 18),
                      Text(
                        '${l10n.salesCount(sales.orders.length)} · ${switch (_range) {
                          'week' => l10n.salesRangeWeek,
                          'all' => l10n.salesRangeAll,
                          _ => l10n.salesRangeMonth,
                        }}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (sales.orders.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(
                            l10n.salesEmpty,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: scheme.onSurfaceVariant),
                          ),
                        ),
                      for (final o in sales.orders) ...[
                        _row(l10n, o),
                        const SizedBox(height: 8),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        l10n.salesFootnote(_percent(sales.commissionBps)),
                        style: TextStyle(
                          fontSize: 11,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  static String _percent(int bps) {
    final p = bps / 100;
    return p == p.roundToDouble() ? p.toStringAsFixed(0) : p.toStringAsFixed(1);
  }

  Widget _errorState(AppLocalizations l10n) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_error ?? l10n.salesLoadError, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: _load, child: Text(l10n.ordersTryAgain)),
        ],
      ),
    ),
  );

  Widget _tile({
    required String label,
    required String amount,
    required String hint,
    required bool filled,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final fg = filled ? scheme.onPrimary : scheme.onSurface;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: filled ? scheme.primary : scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: filled
            ? null
            : Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: filled ? fg : scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: fg,
              ),
            ),
          ),
          Text(
            hint,
            style: TextStyle(
              fontSize: 12,
              color: filled
                  ? fg.withValues(alpha: 0.7)
                  : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(AppLocalizations l10n, api.SaleRow o) {
    final scheme = Theme.of(context).colorScheme;
    final (String tag, Color bg, Color fg) = switch (o.moneyState) {
      'released' => (l10n.salesStateReleased, scheme.primary, scheme.onPrimary),
      'frozen' => (
        l10n.salesStateFrozen,
        AppColors.danger.withValues(alpha: 0.15),
        AppColors.danger,
      ),
      'refunded' => (
        l10n.salesStateRefunded,
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
      ),
      'cash' => (
        l10n.salesStateCash,
        AppColors.warning.withValues(alpha: 0.18),
        scheme.onSurface,
      ),
      'unpaid' => (
        l10n.salesStateUnpaid,
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
      ),
      _ => (
        l10n.salesStateHeld,
        scheme.surfaceContainerHighest,
        scheme.onSurface,
      ),
    };
    final who = [
      o.reference,
      if (o.buyer != null && o.buyer!.isNotEmpty) o.buyer!,
    ].join(' · ');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  o.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  who,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme.onSurfaceVariant,
                  ),
                  children: [
                    TextSpan(text: '${_n(o.grossCents)} − ${_n(o.feeCents)}'),
                    if (o.deliveryCents > 0)
                      TextSpan(text: ' + ${_n(o.deliveryCents)}'),
                    const TextSpan(text: ' = '),
                    TextSpan(
                      text: _n(o.netCents),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
