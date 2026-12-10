import 'package:flutter/material.dart';

import '../Components/order_status_chip.dart';
import '../Components/support_sheet.dart';
import '../Components/saved_note.dart';
import '../api/api_client.dart';
import '../api/models.dart' as api;
import '../api/repositories.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../Components/safe_bottom.dart';
import '../theme/breakpoints.dart';
import '../api/open_link.dart';
import '../api/mobile_money.dart';

/// One purchase, from the buyer's side.
///
/// The escrow state gets the most prominent block on the screen: while the
/// money is held, "Confirm delivery" is the single action that releases it, and
/// the confirmation dialog says so in as many words.
class OrderDetailScreen extends StatefulWidget {
  final String orderId;

  /// True right after an MTN MoMo payment was started: the screen asks the
  /// server for the outcome every few seconds while the buyer approves the
  /// prompt on their phone.
  final bool awaitingMomo;

  const OrderDetailScreen({
    super.key,
    required this.orderId,
    this.awaitingMomo = false,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  api.Order? _order;
  bool _loading = true;
  bool _busy = false;

  /// Set when loading failed. Real API messages are kept verbatim; this
  /// sentinel stands in for anything else, and is localized at build time.
  static const String _kLoadError = '__order_detail_load__';
  String? _error;

  /// Non-null while the order on screen is the copy saved on this device
  /// (the server could not be asked). Money is never moved on a copy: pay,
  /// confirm and cancel stay off until the server answers again.
  SavedReason? _savedReason;

  /// An MTN MoMo payment is waiting for the buyer's approval on the phone.
  bool _momoWaiting = false;

  @override
  void initState() {
    super.initState();
    _load();
    if (widget.awaitingMomo) _watchMomo();
  }

  /// Polls `/orders/:id/pay/refresh` (which asks MTN directly) until the
  /// order is paid, the payment fails, or about two minutes pass. Leaving the
  /// screen stops it; the payment still settles server-side.
  Future<void> _watchMomo() async {
    if (_momoWaiting) return;
    setState(() => _momoWaiting = true);
    final l10n = context.l10n;
    String? outcome;
    for (var i = 0; i < 30 && mounted; i++) {
      await Future<void>.delayed(const Duration(seconds: 4));
      if (!mounted) return;
      try {
        final r = await OrdersRepository.instance.refreshPayment(
          widget.orderId,
        );
        if (r.orderStatus != 'pending_payment') {
          outcome = l10n.momoPaid;
          break;
        }
        if (r.paymentStatus == 'failed') {
          outcome = l10n.momoFailed(r.failureReason ?? '—');
          break;
        }
      } catch (_) {
        // A dropped connection is not a failed payment; keep asking.
      }
    }
    if (!mounted) return;
    setState(() => _momoWaiting = false);
    await _load();
    if (!mounted || outcome == null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(outcome)));
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // Network first. A saved copy only stands in when the network fails,
      // and never for one this device has acted on since (the write dropped
      // it).
      final r = await OrdersRepository.instance.fetchDetail(widget.orderId);
      if (!mounted) return;
      if (!r.isCurrent) {
        // Another account signed in meanwhile: not this one's to show.
        setState(() {
          _order = null;
          _error = _kLoadError;
          _loading = false;
        });
        return;
      }
      setState(() {
        _order = r.value;
        _savedReason = r.savedReason;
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
        _error = _kLoadError;
        _loading = false;
      });
    }
  }

  String _formatDate(DateTime? at) {
    if (at == null) return '';
    return MaterialLocalizations.of(context).formatFullDate(at.toLocal());
  }

  /// Runs [action] then reloads, so the screen always reflects what the server
  /// actually holds rather than an optimistic guess about the money.
  Future<void> _run(
    Future<void> Function() action,
    String successMessage,
  ) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      await action();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(successMessage),
          backgroundColor: AppColors.success,
        ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), backgroundColor: AppColors.danger),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.orderActionFailed),
          backgroundColor: AppColors.danger,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDelivery(api.Order order) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.orderConfirmTitle),
        content: Text(l10n.orderConfirmBody(order.displayTotal)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.orderConfirmKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.orderConfirmRelease),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await _run(
      () => OrdersRepository.instance.confirm(order.id),
      l10n.orderConfirmedSuccess,
    );
  }

  Future<void> _cancelOrder(api.Order order) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.orderCancelTitle),
        content: Text(l10n.orderCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.orderCancelKeep),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.orderCancelConfirm,
              style: const TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await _run(
      () => OrdersRepository.instance.cancel(order.id),
      l10n.orderCancelledSuccess,
    );
  }

  /// Retry (or first-time) payment for an order that is still unpaid.
  Future<void> _pay(api.Order order) async {
    final l10n = context.l10n;
    final choice = await showModalBottomSheet<({String method, String phone})>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PaySheet(initialPhone: order.deliveryPhone ?? ''),
    );
    if (choice == null || !mounted) return;

    setState(() => _busy = true);
    var message = l10n.checkoutPaymentPending;
    try {
      final payment = await OrdersRepository.instance.payWallet(
        order.id,
        method: choice.method,
        phone: choice.phone,
      );
      if (mobileMoneyProviders.contains(payment.provider)) {
        await _load();
        if (!mounted) return;
        setState(() => _busy = false);
        _watchMomo();
        return;
      }
      final url = payment.redirectUrl;
      if (url != null && url.isNotEmpty) {
        final opened = await openExternal(Uri.parse(url), afterAwait: true);
        if (!opened) message = l10n.checkoutPaymentOpenFailed;
      }
    } on ApiException catch (e) {
      message = e.message;
    } catch (_) {
      message = l10n.orderActionFailed;
    }
    await _load();
    if (!mounted) return;
    setState(() => _busy = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// "Something's wrong": pick a reason, freeze the payment, land in the
  /// support chat where the desk answers.
  Future<void> _openDispute(api.Order order) async {
    final l10n = context.l10n;
    final result =
        await showModalBottomSheet<({String reason, String details})>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => const _DisputeSheet(),
        );
    if (result == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await OrdersRepository.instance.dispute(
        order.id,
        reason: result.reason,
        details: result.details,
      );
      await _load();
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.disputeOpened)));
      await openSupportThread(context);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), backgroundColor: AppColors.danger),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.orderActionFailed),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = _order;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          order == null
              ? l10n.orderDetailTitle
              : '${l10n.orderDetailTitle} ${order.reference}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : order == null
              ? _errorState(l10n)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SavedNote(reason: _savedReason, actionsOff: true),
                    Expanded(child: _orderList(l10n, order)),
                  ],
                ),
        ),
      ),
      bottomNavigationBar: order == null ? null : _actions(l10n, order),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _momoWaitingCard(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.momoWaitingTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.momoWaitingBody,
                  style: TextStyle(
                    fontSize: 13,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderList(AppLocalizations l10n, api.Order order) {
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _headerCard(l10n, order),
          if (_momoWaiting) ...[
            const SizedBox(height: 16),
            _momoWaitingCard(l10n),
          ],
          const SizedBox(height: 16),
          _escrowCard(l10n, order),
          const SizedBox(height: 16),
          _timeline(l10n, order),
          // Above the items: when a driver is at the door, the
          // code is the only thing on this screen that matters.
          if (order.shipment != null) ...[
            const SizedBox(height: 16),
            _shipmentCard(l10n, order.shipment!),
          ],
          const SizedBox(height: 16),
          _itemsCard(l10n, order),
          const SizedBox(height: 16),
          _deliveryCard(l10n, order),
          if (order.note != null && order.note!.isNotEmpty) ...[
            const SizedBox(height: 16),
            _noteCard(l10n, order),
          ],
          const SizedBox(height: 16),
          _totalsCard(l10n, order),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _errorState(AppLocalizations l10n) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final message = _error == _kLoadError
        ? l10n.orderDetailLoadError
        : (_error ?? l10n.orderDetailLoadError);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off, size: 44, color: muted),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _load, child: Text(l10n.ordersTryAgain)),
          ],
        ),
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Theme.of(context).dividerColor),
    ),
    child: child,
  );

  Widget _headerCard(AppLocalizations l10n, api.Order order) => _card(
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                order.reference,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.ordersPlacedOn(_formatDate(order.createdAt)),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        StatusChip(status: order.status),
      ],
    ),
  );

  /// Where the parcel is, and — while it is still on its way — the code the
  /// buyer reads out at the door.
  ///
  /// The code is the other half of the escrow promise: the driver cannot close
  /// the delivery without it, so it is the buyer's evidence that "delivered"
  /// means the goods actually arrived. It is set in a monospaced, widely
  /// letter-spaced style because it gets read aloud to a stranger, often in bad
  /// light through a gate.
  Widget _shipmentCard(AppLocalizations l10n, api.Shipment shipment) {
    final scheme = Theme.of(context).colorScheme;
    late final Color color;
    late final IconData icon;
    late final String title;
    late final String body;

    if (shipment.isDelivered) {
      color = AppColors.success;
      icon = Icons.check_circle_outline;
      title = l10n.shipmentDeliveredTitle;
      body = l10n.shipmentDeliveredBody(_formatDate(shipment.deliveredAt));
    } else if (shipment.isFailed) {
      color = AppColors.danger;
      icon = Icons.error_outline;
      title = l10n.shipmentFailedTitle;
      body = shipment.failureReason?.isNotEmpty == true
          ? shipment.failureReason!
          : l10n.shipmentFailedBody;
    } else if (shipment.isOnTheRoad) {
      color = scheme.primary;
      icon = Icons.local_shipping_outlined;
      title = l10n.shipmentOnTheRoadTitle;
      body = l10n.shipmentOnTheRoadBody;
    } else {
      // Dispatched on paper but not yet picked up.
      color = scheme.onSurfaceVariant;
      icon = Icons.inventory_2_outlined;
      title = l10n.shipmentPreparingTitle;
      body = l10n.shipmentPreparingBody;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, color: color),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: TextStyle(color: scheme.onSurface)),
          if (shipment.hasUsableCode) ...[
            const SizedBox(height: 16),
            Text(
              l10n.shipmentCodeTitle,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: color.withValues(alpha: 0.45)),
              ),
              child: Text(
                shipment.proofCode!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 10,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: scheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.shipmentCodeBody,
              style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }

  /// The escrow block — the reason a buyer trusts paying a stranger in-app.
  Widget _escrowCard(AppLocalizations l10n, api.Order order) {
    late final Color color;
    late final IconData icon;
    late final String title;
    late final String body;

    final scheme = Theme.of(context).colorScheme;

    if (order.isEscrowHeld && order.isDisputeOpen) {
      // Frozen: nobody is paid until the desk decides.
      color = AppColors.danger;
      icon = Icons.ac_unit;
      title = l10n.moneyFrozenTitle;
      body = l10n.moneyFrozenBody;
    } else if (order.isEscrowHeld) {
      // Money is in, and protected — the same promise the checkout banner makes.
      color = AppColors.success;
      icon = Icons.lock_outline;
      title = l10n.moneyHeldTitle;
      body = l10n.moneyHeldBody(order.autoReleaseDays);
    } else if (order.isCashOnDelivery &&
        !order.isCompleted &&
        !order.isCancelled) {
      color = AppColors.warning;
      icon = Icons.payments_outlined;
      title = l10n.moneyCashTitle;
      body = l10n.moneyCashBody(order.displayTotal);
    } else if (order.isEscrowReleased && order.confirmedAt == null) {
      // Released without the buyer ever confirming: this shop doesn't use
      // escrow, so the money settled the moment they paid. Telling them "you
      // confirmed delivery" would credit them with a step they never took, on
      // the one screen where they are trying to work out what protects them.
      color = scheme.onSurfaceVariant;
      icon = Icons.payments_outlined;
      title = l10n.orderPaidDirectTitle;
      body = l10n.orderPaidDirectBody;
    } else if (order.isEscrowReleased) {
      color = scheme.primary;
      icon = Icons.task_alt;
      title = l10n.orderEscrowReleasedTitle;
      body = l10n.orderEscrowReleasedBody;
    } else if (order.isEscrowRefunded) {
      color = scheme.onSurfaceVariant;
      icon = Icons.undo;
      title = l10n.orderEscrowRefundedTitle;
      body = l10n.orderEscrowRefundedBody;
    } else {
      // Nothing charged yet: an amber "waiting on you", never a green all-clear.
      color = AppColors.warning;
      icon = Icons.hourglass_empty;
      title = l10n.orderEscrowPendingTitle;
      body = l10n.orderEscrowPendingBody;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // A 6% wash vanishes on the dark ground; 12% reads on both.
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.moneyTitle,
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: const TextStyle(fontSize: 13, height: 1.4)),
          // Nobody's money sits in limbo forever — say when it moves on its own.
          if (order.isEscrowHeld &&
              !order.isDisputeOpen &&
              order.autoReleaseAt != null) ...[
            const SizedBox(height: 8),
            Text(
              l10n.moneyAutoRelease(_formatDate(order.autoReleaseAt)),
              style: TextStyle(
                fontSize: 12,
                color: scheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Paid → packing → on the way → delivered → released, with the step the
  /// order is on highlighted. Built from the order's own fields so it reads
  /// the same before and after a refresh.
  Widget _timeline(AppLocalizations l10n, api.Order order) {
    final scheme = Theme.of(context).colorScheme;
    final cash = order.isCashOnDelivery;
    final shipment = order.shipment;
    final delivered =
        order.deliveredAt != null || (shipment?.isDelivered ?? false);
    final onTheWay =
        order.isFulfilled || (shipment?.isOnTheRoad ?? false) || delivered;
    final finished = order.isEscrowReleased || (cash && order.isCompleted);
    final started = !order.isPendingPayment;

    final steps = <({String title, String? body})>[
      (
        title: !started
            ? l10n.stepWaitingPayment
            : cash
            ? l10n.stepPaidCash
            : l10n.stepPaid,
        body: order.paidAt == null ? null : _formatDate(order.paidAt),
      ),
      (title: l10n.stepPacking, body: l10n.stepPackingBody),
      (title: l10n.stepOnTheWay, body: order.deliveryLabel),
      (
        title: l10n.stepDelivered,
        body: cash ? null : l10n.stepDeliveredBody(order.autoReleaseDays),
      ),
      (
        title: cash ? l10n.stepCashPaid : l10n.stepReleased,
        body: cash ? null : l10n.stepReleasedBody,
      ),
    ];
    final at = finished
        ? 4
        : delivered
        ? 3
        : onTheWay
        ? 2
        : started
        ? 1
        : 0;
    final accent = order.isDisputeOpen ? AppColors.danger : scheme.primary;

    return _card(
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < at || (i == at && finished)
                              ? accent
                              : scheme.surface,
                          border: Border.all(
                            width: 2,
                            color: i <= at
                                ? accent
                                : Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      if (i < steps.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            constraints: const BoxConstraints(minHeight: 18),
                            color: i < at
                                ? accent
                                : Theme.of(context).dividerColor,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            steps[i].title,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: i <= at
                                  ? scheme.onSurface
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                          if (steps[i].body?.isNotEmpty ?? false)
                            Text(
                              steps[i].body!,
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _itemsCard(AppLocalizations l10n, api.Order order) => _card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.orderDetailItems,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        for (final item in order.items) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.titleSnapshot,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${l10n.orderDetailQuantity(item.quantity)} · ${item.displayUnitPrice}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                item.displayLineTotal,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ],
    ),
  );

  Widget _deliveryCard(AppLocalizations l10n, api.Order order) => _card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.orderDetailDelivery,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _infoRow(Icons.person_outline, order.deliveryName),
        _infoRow(Icons.phone_outlined, order.deliveryPhone),
        _infoRow(Icons.location_on_outlined, order.deliveryAddress),
        _infoRow(Icons.location_city_outlined, order.deliveryCity),
      ],
    ),
  );

  Widget _infoRow(IconData icon, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  Widget _noteCard(AppLocalizations l10n, api.Order order) => _card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.orderDetailNote,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(order.note!, style: const TextStyle(fontSize: 13, height: 1.4)),
      ],
    ),
  );

  Widget _totalsCard(AppLocalizations l10n, api.Order order) => _card(
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.orderDetailSubtotal,
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            Text(order.displaySubtotal, style: const TextStyle(fontSize: 13)),
          ],
        ),
        if (order.deliveryFeeCents > 0) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.checkoutDeliveryLine,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                order.displayDeliveryFee,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        ],
        const Divider(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.orderDetailTotal,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              order.displayTotal,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  /// Only ever one primary action: release the money, or pay/cancel before any
  /// has moved.
  Widget? _actions(AppLocalizations l10n, api.Order order) {
    final scheme = Theme.of(context).colorScheme;
    final buttons = <Widget>[];
    // A saved copy, or an action already running: nothing can be pressed.
    final off = _busy || _savedReason != null;

    if (order.canConfirm) {
      buttons.add(
        ElevatedButton.icon(
          // Releasing the money is a success action, so it keeps the green even
          // where the brand CTA would otherwise be lime/black.
          onPressed: off ? null : () => _confirmDelivery(order),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          icon: _busy
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.check_circle_outline),
          label: Text(
            l10n.orderReleaseCta,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    if (order.canDispute) {
      buttons.add(
        OutlinedButton.icon(
          onPressed: off ? null : () => _openDispute(order),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.danger,
            side: BorderSide(color: AppColors.danger.withValues(alpha: 0.5)),
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          icon: const Icon(Icons.report_problem_outlined),
          label: Text(l10n.orderDisputeCta),
        ),
      );
    }

    if (order.isDisputeOpen) {
      buttons.add(
        OutlinedButton.icon(
          onPressed: () => openSupportThread(context),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          icon: const Icon(Icons.chat_bubble_outline),
          label: Text(l10n.orderOpenSupportChat),
        ),
      );
    }

    if (order.canPay) {
      buttons.add(
        ElevatedButton.icon(
          onPressed: off ? null : () => _pay(order),
          style: ElevatedButton.styleFrom(
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(
            l10n.orderPayNow,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    if (order.canCancel) {
      buttons.add(
        OutlinedButton.icon(
          onPressed: off ? null : () => _cancelOrder(order),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.danger,
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          icon: const Icon(Icons.close),
          label: Text(l10n.orderCancel),
        ),
      );
    }

    if (buttons.isEmpty) return null;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < buttons.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              buttons[i],
            ],
          ],
        ),
      ),
    );
  }
}

/// Wallet + number picker used when paying an order that is still unpaid.
class _PaySheet extends StatefulWidget {
  final String initialPhone;

  const _PaySheet({required this.initialPhone});

  @override
  State<_PaySheet> createState() => _PaySheetState();
}

class _PaySheetState extends State<_PaySheet> {
  late final TextEditingController _phoneController = TextEditingController(
    text: widget.initialPhone,
  );
  String _method = 'mtn_momo';
  String? _error;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 4,
        bottom: safeBottom(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.checkoutPaymentTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          RadioListTile<String>(
            value: 'mtn_momo',
            groupValue: _method,
            onChanged: (v) => setState(() => _method = v ?? _method),
            title: Text(l10n.checkoutMethodMtn),
            contentPadding: EdgeInsets.zero,
          ),
          RadioListTile<String>(
            value: 'orange_money',
            groupValue: _method,
            onChanged: (v) => setState(() => _method = v ?? _method),
            title: Text(l10n.checkoutMethodOrange),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: l10n.checkoutMomoLabel,
              helperText: l10n.checkoutMomoHelper,
              helperMaxLines: 2,
              errorText: _error,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final phone = _phoneController.text.trim();
                if (phone.isEmpty) {
                  setState(() => _error = l10n.checkoutMomoRequired);
                  return;
                }
                Navigator.pop(context, (method: _method, phone: phone));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                l10n.orderPayNow,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The reasons a buyer can give, and room to say more.
class _DisputeSheet extends StatefulWidget {
  const _DisputeSheet();

  @override
  State<_DisputeSheet> createState() => _DisputeSheetState();
}

class _DisputeSheetState extends State<_DisputeSheet> {
  String? _reason;
  final _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reasons = <(String, String)>[
      ('not_arrived', l10n.disputeNotArrived),
      ('not_as_described', l10n.disputeNotAsDescribed),
      ('damaged', l10n.disputeDamaged),
      ('wrong_item', l10n.disputeWrongItem),
      ('other', l10n.disputeOther),
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.disputeTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final r in reasons)
                  ChoiceChip(
                    label: Text(r.$2),
                    selected: _reason == r.$1,
                    onSelected: (_) => setState(() => _reason = r.$1),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _details,
              maxLines: 3,
              maxLength: 2000,
              decoration: InputDecoration(
                hintText: l10n.disputeDetailsHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: _reason == null
                  ? null
                  : () => Navigator.pop(context, (
                      reason: _reason!,
                      details: _details.text,
                    )),
              child: Text(l10n.disputeSubmit),
            ),
          ],
        ),
      ),
    );
  }
}
