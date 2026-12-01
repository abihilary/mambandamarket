import 'package:flutter/material.dart';

import '../api/api_client.dart';
import '../api/models.dart' as api;
import '../api/repositories.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/breakpoints.dart';

/// Taking money out to mobile money: amount chips, the saved number (checked
/// by MTN where possible), the fee and what arrives — then either "on its
/// way" or "requested" with the reason it waits.
///
/// The fee shown here uses the server's own rule (SalesSummary.feeFor); the
/// server recomputes it and is what counts. Pops `true` when money moved.
class WithdrawScreen extends StatefulWidget {
  final api.SalesSummary sales;
  const WithdrawScreen({super.key, required this.sales});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  late int _amount;
  List<api.PayoutNumber> _numbers = const [];
  String? _numberId;
  bool _loadingNumbers = true;
  bool _busy = false;
  ({api.Payout payout, bool sent})? _result;

  int get _available => widget.sales.availableCents;

  @override
  void initState() {
    super.initState();
    _amount = _available;
    _loadNumbers();
  }

  Future<void> _loadNumbers() async {
    try {
      final list = await WalletRepository.instance.payoutNumbers();
      if (!mounted) return;
      setState(() {
        _numbers = list;
        _numberId ??= list.isEmpty ? null : list.first.id;
        _loadingNumbers = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingNumbers = false);
    }
  }

  String _money(int cents) => api.formatPrice(cents, currency: 'XAF');
  String _n(int cents) => _money(cents).replaceAll(RegExp(r'\s*FCFA'), '');

  api.PayoutNumber? get _number {
    for (final n in _numbers) {
      if (n.id == _numberId) return n;
    }
    return null;
  }

  Future<void> _addNumber() async {
    final l10n = context.l10n;
    final controller = TextEditingController();
    final raw = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.withdrawAddNumber,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.withdrawNumberLabel,
                  hintText: '677 12 34 56',
                  prefixText: '+237 ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.withdrawRules(
                  _money(widget.sales.dailyReviewCents),
                  widget.sales.newNumberHoldHours,
                ),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.pop(ctx, controller.text.trim()),
                child: Text(l10n.withdrawSaveNumber),
              ),
            ],
          ),
        ),
      ),
    );
    controller.dispose();
    if (raw == null || raw.isEmpty || !mounted) return;
    setState(() => _busy = true);
    try {
      final n = await WalletRepository.instance.addPayoutNumber(raw);
      if (!mounted) return;
      setState(() {
        _numbers = [..._numbers, n];
        _numberId = n.id;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), backgroundColor: AppColors.danger),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final number = _number;
    if (number == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.withdrawNoNumber)));
      return;
    }
    if (_amount < widget.sales.minWithdrawalCents) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.withdrawTooLow(_money(widget.sales.minWithdrawalCents)),
          ),
        ),
      );
      return;
    }
    if (_amount > _available) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.withdrawTooHigh)));
      return;
    }
    setState(() => _busy = true);
    try {
      final r = await WalletRepository.instance.withdraw(
        amountCents: _amount,
        numberId: number.id,
      );
      if (!mounted) return;
      setState(() => _result = r);
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), backgroundColor: AppColors.danger),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.payoutError),
          backgroundColor: AppColors.danger,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = _result;
    return PopScope(
      canPop: result == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.pop(context, true);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.withdrawTitle,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: ContentFrame(
          maxWidth: Breakpoints.form,
          child: SafeArea(
            child: result == null ? _form(l10n) : _done(l10n, result),
          ),
        ),
        bottomNavigationBar: result != null
            ? null
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: FilledButton(
                    onPressed: _busy || _amount <= 0 ? null : _send,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: _busy
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            l10n.withdrawCta(_money(_amount)),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _form(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    final fee = widget.sales.feeFor(_amount);
    final chips = <(String, int)>[
      ('10k', 10000),
      ('25k', 25000),
      ('50k', 50000),
      (l10n.withdrawAll, _available),
    ].where((c) => c.$2 <= _available).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text.rich(
          TextSpan(
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            text: l10n.withdrawAvailable(_money(_available)),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Column(
            children: [
              FittedBox(
                child: Text(
                  _n(_amount),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                'FCFA',
                style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final c in chips) ...[
              Expanded(
                child: ChoiceChip(
                  label: SizedBox(
                    width: double.infinity,
                    child: Text(c.$1, textAlign: TextAlign.center),
                  ),
                  selected: _amount == c.$2,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _amount = c.$2),
                ),
              ),
              if (c != chips.last) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 14),
        if (_loadingNumbers)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          )
        else ...[
          for (final n in _numbers) ...[
            _numberTile(l10n, n),
            const SizedBox(height: 8),
          ],
          OutlinedButton.icon(
            onPressed: _busy ? null : _addNumber,
            icon: const Icon(Icons.add),
            label: Text(l10n.withdrawAddNumber),
          ),
        ],
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.withdrawFee,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                  Text(
                    _money(fee),
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.withdrawYouReceive,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    _money(_amount - fee),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.withdrawRules(
            _money(widget.sales.dailyReviewCents),
            widget.sales.newNumberHoldHours,
          ),
          style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _numberTile(AppLocalizations l10n, api.PayoutNumber n) {
    final scheme = Theme.of(context).colorScheme;
    final selected = n.id == _numberId;
    final mtn = n.network == 'mtn_momo';
    final String sub;
    if (!n.ready && n.holdUntil != null) {
      sub = l10n.withdrawNumberWaiting(
        MaterialLocalizations.of(
          context,
        ).formatShortDate(n.holdUntil!.toLocal()),
      );
    } else if (!mtn) {
      sub = l10n.withdrawOrangeNote;
    } else if (n.verified && (n.holderName ?? '').isNotEmpty) {
      sub = l10n.withdrawNumberChecked(n.holderName!);
    } else {
      sub = l10n.withdrawNumberUnchecked;
    }
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => setState(() => _numberId = n.id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? scheme.primary : Theme.of(context).dividerColor,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                // The networks' own brand colours, fixed in both themes.
                color: mtn ? const Color(0xFFFFCC00) : const Color(0xFFFF7900),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                mtn ? 'MTN' : 'OM',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0A0B10),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    n.masked,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    sub,
                    style: TextStyle(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _done(AppLocalizations l10n, ({api.Payout payout, bool sent}) r) {
    final scheme = Theme.of(context).colorScheme;
    final compact = r.payout.id.replaceAll('-', '').toUpperCase();
    final ref = compact.length <= 8 ? compact : compact.substring(0, 8);
    final net = _money(r.payout.netCents);
    final String title;
    final String body;
    if (r.sent || r.payout.status == 'paid') {
      title = l10n.withdrawSentTitle(net);
      body = l10n.withdrawSentBody(ref);
    } else if (r.payout.holdUntil != null && r.payout.reviewReason == null) {
      title = l10n.withdrawQueuedTitle;
      body = l10n.withdrawQueuedHold(
        MaterialLocalizations.of(
          context,
        ).formatShortDate(r.payout.holdUntil!.toLocal()),
        ref,
      );
    } else {
      title = l10n.withdrawQueuedTitle;
      body = l10n.withdrawQueuedReview(ref);
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                r.sent ? Icons.check : Icons.schedule,
                size: 36,
                color: scheme.onPrimary,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.withdrawBack),
            ),
          ],
        ),
      ),
    );
  }
}
