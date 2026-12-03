import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../api/models.dart' show formatPrice;
import '../../api/store_money.dart';
import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_tokens.dart';

/// The seller dashboard's row: how the shop gets paid for items riders carry
/// (doc 20). Hidden for people without a shop.
class DeliveryPaymentTile extends StatefulWidget {
  const DeliveryPaymentTile({super.key});

  @override
  State<DeliveryPaymentTile> createState() => _DeliveryPaymentTileState();
}

class _DeliveryPaymentTileState extends State<DeliveryPaymentTile> {
  DeliveryPayment? _payment;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final p = await StoreMoneyRepository.instance.payment();
      if (mounted) {
        setState(() {
          _payment = p;
          _loaded = true;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loaded = true);
    }
  }

  Future<void> _open() async {
    final saved = await Navigator.push<DeliveryPayment>(
      context,
      MaterialPageRoute(builder: (_) => DeliveryPaymentScreen(initial: _payment)),
    );
    if (saved != null && mounted) setState(() => _payment = saved);
  }

  @override
  Widget build(BuildContext context) {
    final p = _payment;
    if (_loaded && p != null && !p.hasStore) return const SizedBox.shrink();
    final l10n = context.l10n;
    final String subtitle;
    if (!_loaded) {
      subtitle = l10n.payModeHint;
    } else if (p?.collects == true) {
      subtitle = l10n.payModeCollectsTo(p!.msisdnMasked ?? '');
    } else if (p?.mode == 'self') {
      subtitle = l10n.payModeSelfShort;
    } else {
      subtitle = l10n.payModeNotSet;
    }
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        key: const Key('delivery-payment-tile'),
        leading: Icon(Icons.payments_outlined, color: context.tokens.accentInk),
        title: Text(l10n.payModeTitle),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: _open,
      ),
    );
  }
}

/// Choose how the shop takes money for deliveries. "Mambanda collects for me"
/// needs the number Mambanda pays.
class DeliveryPaymentScreen extends StatefulWidget {
  const DeliveryPaymentScreen({super.key, this.initial});

  final DeliveryPayment? initial;

  @override
  State<DeliveryPaymentScreen> createState() => _DeliveryPaymentScreenState();
}

class _DeliveryPaymentScreenState extends State<DeliveryPaymentScreen> {
  late String _mode = widget.initial?.mode ?? 'collect_for_me';
  final _msisdn = TextEditingController();
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  bool _saving = false;
  String? _error;

  bool get _hasSavedNumber => widget.initial?.msisdnMasked != null;

  @override
  void dispose() {
    _msisdn.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_mode == 'collect_for_me' && !_hasSavedNumber && _msisdn.text.trim().isEmpty) {
      setState(() => _error = l10n.payModeNumberRequired);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final saved = await StoreMoneyRepository.instance.setPayment(
        mode: _mode,
        msisdn: _mode == 'collect_for_me' ? _msisdn.text : null,
        name: _mode == 'collect_for_me' ? _name.text : null,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.payModeSaved)));
      Navigator.pop(context, saved);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = e.code == 'invalid_number' ? l10n.payModeNumberInvalid : (e.code == 'network' ? e.message : l10n.addrSaveFailed);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    Widget option(String value, String title, String body, {String? badge}) {
      final selected = _mode == value;
      return Material(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          key: Key('pay-mode-$value'),
          borderRadius: BorderRadius.circular(14),
          onTap: () => setState(() => _mode = value),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: selected ? tokens.accentInk : Colors.transparent, width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, color: selected ? tokens.accentInk : scheme.outline),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          if (badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: tokens.accentFill, borderRadius: BorderRadius.circular(6)),
                              child: Text(badge, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: tokens.onAccentFill)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(body, style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.payModeTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(l10n.payModeIntro, style: TextStyle(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 16),
            option('collect_for_me', l10n.payModeCollect, l10n.payModeCollectBody, badge: l10n.payModeRecommended),
            if (_mode == 'collect_for_me') ...[
              const SizedBox(height: 12),
              TextField(
                key: const Key('pay-mode-msisdn'),
                controller: _msisdn,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.payModeNumberLabel,
                  hintText: _hasSavedNumber ? widget.initial!.msisdnMasked : '6XX XX XX XX',
                  helperText: _hasSavedNumber ? l10n.payModeNumberKeep : l10n.payModeNumberHelp,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _name,
                decoration: InputDecoration(
                  labelText: l10n.payModeNameLabel,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
            const SizedBox(height: 12),
            option('self', l10n.payModeSelf, l10n.payModeSelfBody),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: AppColors.danger)),
            ],
            const SizedBox(height: 20),
            FilledButton(
              key: const Key('pay-mode-save'),
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(l10n.payModeSave),
            ),
          ],
        ),
      ),
    );
  }
}

/// The seller dashboard's row for deliveries booked from the shop's listings.
class SellerDeliveryOrdersTile extends StatelessWidget {
  const SellerDeliveryOrdersTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        key: const Key('seller-delivery-orders-tile'),
        leading: Icon(Icons.local_shipping_outlined, color: context.tokens.accentInk),
        title: Text(l10n.sellerDeliveriesTitle),
        subtitle: Text(l10n.sellerDeliveriesHint),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SellerDeliveryOrdersScreen())),
      ),
    );
  }
}

class SellerDeliveryOrdersScreen extends StatefulWidget {
  const SellerDeliveryOrdersScreen({super.key});

  @override
  State<SellerDeliveryOrdersScreen> createState() => _SellerDeliveryOrdersScreenState();
}

class _SellerDeliveryOrdersScreenState extends State<SellerDeliveryOrdersScreen> {
  late Future<(List<SellerDeliveryOrder>, DeliveryPayment?)> _future = _load();

  Future<(List<SellerDeliveryOrder>, DeliveryPayment?)> _load() async {
    final results = await Future.wait([
      StoreMoneyRepository.instance.orders(),
      StoreMoneyRepository.instance.payment().then<DeliveryPayment?>((p) => p, onError: (_) => null),
    ]);
    return (results[0] as List<SellerDeliveryOrder>, results[1] as DeliveryPayment?);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sellerDeliveriesTitle)),
      body: FutureBuilder<(List<SellerDeliveryOrder>, DeliveryPayment?)>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) {
            return Center(
              child: TextButton.icon(
                onPressed: () => setState(() => _future = _load()),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.shipRetry),
              ),
            );
          }
          final (orders, payment) = snap.data!;
          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _future = _load());
              await _future;
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                if (payment != null && !payment.collects) ...[
                  _Nudge(payment: payment),
                  const SizedBox(height: 12),
                ],
                if (orders.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 48),
                    child: Text(l10n.sellerDeliveriesEmpty, textAlign: TextAlign.center, style: TextStyle(color: scheme.onSurfaceVariant)),
                  )
                else
                  for (final o in orders) ...[
                    _OrderCard(order: o, payment: payment),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Nudge extends StatelessWidget {
  const _Nudge({required this.payment});
  final DeliveryPayment payment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tokens = context.tokens;
    return Material(
      color: tokens.accentFill,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DeliveryPaymentScreen(initial: payment))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(Icons.lightbulb_outline, color: tokens.onAccentFill),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.payModeNudge, style: TextStyle(color: tokens.onAccentFill, fontWeight: FontWeight.w600))),
              Icon(Icons.chevron_right, color: tokens.onAccentFill),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.payment});

  final SellerDeliveryOrder order;
  final DeliveryPayment? payment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final o = order;
    final item = o.itemCents;
    final payout = o.sellerPayoutCents;
    final fee = item != null && payout != null ? item - payout : 0;
    final String moneyState = switch (o.remitStatus) {
      'paid' => l10n.sellerDeliveryPaid,
      'due' => l10n.sellerDeliveryDue,
      'cancelled' => l10n.sellerDeliveryCancelled,
      _ => l10n.sellerDeliveryAfter,
    };
    Widget line(String label, String value, {bool strong = false}) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontSize: strong ? 14 : 13, fontWeight: strong ? FontWeight.w800 : FontWeight.w500))),
          Text(
            value,
            style: TextStyle(fontSize: strong ? 15 : 13, fontWeight: strong ? FontWeight.w800 : FontWeight.w600, color: strong ? tokens.accentInk : null),
          ),
        ],
      ),
    );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            [?o.reference, ?o.carrierName].join(' · '),
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Text(o.itemTitle ?? '—', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: scheme.surface, borderRadius: BorderRadius.circular(999)),
            child: Text(
              o.paidAtDoor ? l10n.sellerDeliveryDoorChip : l10n.sellerDeliveryDirectChip,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          if (o.pickupCode != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: Text(l10n.sellerDeliveryCodeLabel, style: const TextStyle(fontSize: 13))),
                Text(
                  o.pickupCode!,
                  key: Key('pickup-code-${o.id}'),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 4, color: tokens.accentInk),
                ),
              ],
            ),
          ],
          if (o.paidAtDoor && item != null && payout != null) ...[
            const Divider(height: 20),
            line(l10n.sellerDeliveryItem, formatPrice(item)),
            if (fee > 0) line(l10n.sellerDeliveryFee, '−${formatPrice(fee)}'),
            line(l10n.sellerDeliveryYouGet, formatPrice(payout), strong: true),
            const SizedBox(height: 2),
            Text(
              [moneyState, if (payment?.msisdnMasked != null && o.remitStatus != 'paid') l10n.sellerDeliveryTo(payment!.msisdnMasked!)].join(' · '),
              style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
            ),
            if (o.remitStatus == 'none') ...[
              const SizedBox(height: 6),
              Text(l10n.sellerDeliveryNoCash, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ],
          ] else ...[
            const SizedBox(height: 8),
            Text(l10n.sellerDeliveryDirectNote, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }
}
