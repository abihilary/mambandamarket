import 'dart:async';

import 'package:flutter/material.dart';

import '../Components/exit_leading.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/models.dart' show formatPrice;
import '../api/open_link.dart';
import '../api/mobile_money.dart';
import '../api/share_links.dart';
import '../api/subscriptions.dart';
import '../l10n/l10n.dart';
import '../theme/breakpoints.dart';

/// Choose and pay for a seller plan (server: /subscriptions, 0101).
///
/// This screen used to wait two seconds and carry on as if a payment had gone
/// through. Now the plans, prices and the on/off switch come from the server,
/// and paying is a mobile money request (MTN MoMo or Orange Money, picked by
/// the number's prefix) the seller approves on their phone, polled the way a
/// coins top-up is.
///
/// Two ways in:
///   * onboarding (after choosing a seller role): it ends by going on to the
///     seller or business setup, paid or not;
///   * an upgrade (Account, the listing limit, the publish button): it ends by
///     going back, with `true` when a plan was bought.
class SubscriptionScreen extends StatefulWidget {
  final String roleType; // 'buyer_seller' or 'business'

  /// Null: decided by whether there is a screen to go back to (sign-in opens
  /// this as the only screen during onboarding).
  final bool? onboarding;

  const SubscriptionScreen({super.key, required this.roleType, this.onboarding});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

enum _Stage { pick, wait, done, failed }

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  SubOffer? _offer;
  bool _loading = true;
  String? _loadError;

  bool _annual = false;
  String? _plan;
  late final TextEditingController _number = TextEditingController(
    text: AuthService.instance.me.value?.profile?.phone ?? '',
  );

  _Stage _stage = _Stage.pick;
  bool _sending = false;
  String? _error;
  SubCheckout? _checkout;
  SubCurrent? _after;
  Timer? _poll;
  int _polls = 0;

  bool get _onboarding => widget.onboarding ?? !Navigator.of(context).canPop();

  /// The server routes by prefix too; this only names the right operator.
  bool get _orange => mobileMoneyOperator(_number.text) == 'orange_money';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _poll?.cancel();
    _number.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final o = await SubscriptionsRepository.instance.offer();
      if (!mounted) return;
      setState(() {
        _offer = o;
        _loading = false;
        _loadError = null;
        // Start on the plan already running, else the badged one, else the first.
        _plan ??= o.current != null && o.plan(o.current!.plan) != null
            ? o.current!.plan
            : (o.plans.where((p) => p.badge('en') != null).firstOrNull ?? o.plans.firstOrNull)?.key;
        if (o.current != null) _annual = o.current!.billingCycle == 'annual';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = e is ApiException ? e.message : context.l10n.subLoadError;
      });
    }
  }

  /// Leave the screen the way it was entered.
  void _finish({required bool bought}) {
    if (_onboarding) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        widget.roleType == 'business' ? '/bussiness' : '/seller-onboard',
        (_) => false,
      );
    } else {
      Navigator.of(context).pop(bought);
    }
  }

  Future<void> _pay() async {
    final plan = _offer?.plan(_plan ?? '');
    if (plan == null || _sending) return;
    final l10n = context.l10n;
    final digits = _number.text.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length < 8) {
      setState(() => _error = l10n.topUpErrorNumber);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final c = await SubscriptionsRepository.instance.checkout(
        plan: plan.key,
        annual: _annual,
        msisdn: _number.text.trim(),
        method: _orange ? 'orange_money' : 'mtn_momo',
      );
      if (!mounted) return;
      setState(() {
        _sending = false;
        _checkout = c;
        _stage = c.succeeded ? _Stage.done : c.isPending ? _Stage.wait : _Stage.failed;
      });
      if (c.succeeded) await _settled();
      if (c.isPending) _startPolling();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = switch (e.code) {
          'invalid_phone' => l10n.topUpErrorNumber,
          'checkout_in_progress' => l10n.subInProgress,
          'plans_unavailable' || 'provider_not_configured' || 'plan_not_found' => l10n.subUnavailableNow,
          _ => e.message,
        };
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = l10n.walletErrorGeneric;
      });
    }
  }

  /// The plan is on: refresh /me so the listing allowance updates everywhere.
  Future<void> _settled() async {
    try {
      await AuthService.instance.refreshMe();
    } catch (_) {
      // The plan is paid either way; the next /me load shows it.
    }
  }

  /// Every 3 s for the first minute, then every 10 s. The server asks the operator on
  /// each poll, so this is also what settles it when the callback is slow.
  void _startPolling() {
    _poll?.cancel();
    _polls = 0;
    void tick() {
      _poll = Timer(Duration(seconds: _polls < 20 ? 3 : 10), () async {
        _polls++;
        final c = _checkout;
        if (c == null || !mounted) return;
        try {
          final now = await SubscriptionsRepository.instance.status(c.id);
          if (!mounted) return;
          if (now.checkout.succeeded) {
            setState(() {
              _checkout = now.checkout;
              _after = now.current;
              _stage = _Stage.done;
            });
            await _settled();
            return;
          }
          if (!now.checkout.isPending) {
            setState(() {
              _checkout = now.checkout;
              _stage = _Stage.failed;
            });
            return;
          }
        } catch (_) {
          // A dropped poll is not an answer; keep asking.
        }
        if (mounted && _polls < 80) tick();
      });
    }

    tick();
  }

  String _date(DateTime d) => MaterialLocalizations.of(context).formatMediumDate(d);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: _stage == _Stage.done
            ? CloseButton(onPressed: () => _finish(bought: true))
            : exitLeading(context),
        title: Text(l10n.subSelectPlan),
        elevation: 0,
      ),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: SafeArea(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _loadError != null
                  ? _Message(
                      icon: Icons.cloud_off_outlined,
                      title: _loadError!,
                      action: l10n.topUpTryAgain,
                      onAction: () {
                        setState(() => _loading = true);
                        _load();
                      },
                    )
                  : !_offer!.enabled || _offer!.plans.isEmpty
                      ? _Message(
                          icon: Icons.workspace_premium_outlined,
                          title: l10n.subUnavailableTitle,
                          body: l10n.subUnavailableBody(_offer!.freeListingLimit),
                          action: l10n.subContinue,
                          onAction: () => _finish(bought: false),
                        )
                      : switch (_stage) {
                          _Stage.pick => _picker(context),
                          _Stage.wait => _waiting(context),
                          _Stage.done => _success(context),
                          _Stage.failed => _failure(context),
                        },
        ),
      ),
    );
  }

  Widget _picker(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final o = _offer!;
    final lang = Localizations.localeOf(context).languageCode;
    final plan = o.plan(_plan ?? '');
    final current = o.current;
    final currentPlan = current == null ? null : o.plan(current.plan);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              if (current != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.until == null
                            ? (currentPlan?.name(lang) ?? current.plan)
                            : l10n.subCurrentPlan(currentPlan?.name(lang) ?? current.plan, _date(current.until!)),
                        style: TextStyle(fontWeight: FontWeight.w700, color: cs.onPrimaryContainer),
                      ),
                      const SizedBox(height: 4),
                      Text(l10n.subCurrentHint, style: TextStyle(fontSize: 13, color: cs.onPrimaryContainer)),
                    ],
                  ),
                ),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: false, label: Text(l10n.subMonthly)),
                  ButtonSegment(value: true, label: Text(l10n.subYearly)),
                ],
                selected: {_annual},
                onSelectionChanged: (s) => setState(() => _annual = s.first),
              ),
              const SizedBox(height: 16),
              for (final p in o.plans)
                _PlanCard(
                  plan: p,
                  lang: lang,
                  annual: _annual,
                  selected: p.key == _plan,
                  onTap: () => setState(() => _plan = p.key),
                ),
              const SizedBox(height: 4),
              Text(
                l10n.subFreeAllowance(o.freeListingLimit, o.activeListings),
                style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _number,
                // Rebuild so the button names the operator the number belongs to.
                onChanged: (_) => setState(() {}),
                keyboardType: TextInputType.phone,
                autofillHints: const [AutofillHints.telephoneNumber],
                decoration: InputDecoration(
                  labelText: l10n.topUpNumber,
                  prefixIcon: const Icon(Icons.phone_iphone),
                  border: const OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: TextStyle(color: cs.error)),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => openExternal(Uri.parse('${ShareLinks.siteBase}/terms')),
                    child: Text(l10n.subTermsOfUse, style: const TextStyle(fontSize: 12)),
                  ),
                  Text('•', style: TextStyle(color: cs.onSurfaceVariant)),
                  TextButton(
                    onPressed: () => openExternal(Uri.parse('${ShareLinks.siteBase}/privacy')),
                    child: Text(l10n.subPrivacyPolicy, style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          decoration: BoxDecoration(
            color: cs.surface,
            border: Border(top: BorderSide(color: cs.outlineVariant)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: plan == null || _sending ? null : _pay,
                  style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: _sending
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
                      : Text(plan == null
                          ? l10n.subSelectPlan
                          : (_orange ? l10n.subPayOrange : l10n.subPay)(formatPrice(plan.priceFor(annual: _annual)))),
                ),
              ),
              if (_onboarding)
                TextButton(
                  onPressed: _sending ? null : () => _finish(bought: false),
                  child: Text(l10n.subContinueFree),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _waiting(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(28),
      children: [
        const SizedBox(height: 24),
        const Center(child: SizedBox(width: 56, height: 56, child: CircularProgressIndicator())),
        const SizedBox(height: 28),
        Text(l10n.topUpApproveTitle,
            textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Text(_orange ? l10n.subApproveBodyOrange : l10n.subApproveBody, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
        const SizedBox(height: 18),
        Text(l10n.subLeave, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
        const SizedBox(height: 18),
        Center(
          child: TextButton(
            onPressed: () => _finish(bought: false),
            child: Text(l10n.subContinue),
          ),
        ),
      ],
    );
  }

  Widget _success(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final c = _checkout!;
    final name = _offer?.plan(c.plan)?.name(lang) ?? c.plan;
    final until = _after?.until;
    return ListView(
      padding: const EdgeInsets.all(28),
      children: [
        const SizedBox(height: 24),
        Icon(Icons.verified, size: 64, color: cs.primary),
        const SizedBox(height: 20),
        Text(l10n.subDoneTitle(name),
            textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        if (until != null) ...[
          const SizedBox(height: 8),
          Text(l10n.subDoneUntil(_date(until)), textAlign: TextAlign.center),
        ],
        const SizedBox(height: 8),
        Text(
          c.sandbox ? l10n.topUpSandbox : l10n.topUpReceipt(c.receipt),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 28),
        FilledButton(onPressed: () => _finish(bought: true), child: Text(l10n.subContinue)),
      ],
    );
  }

  Widget _failure(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(28),
      children: [
        const SizedBox(height: 24),
        Icon(Icons.error_outline, size: 64, color: cs.error),
        const SizedBox(height: 20),
        Text(l10n.topUpFailed,
            textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        if ((_checkout?.failureReason ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(_checkout!.failureReason!, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
        ],
        const SizedBox(height: 28),
        FilledButton(
          onPressed: () => setState(() {
            _stage = _Stage.pick;
            _checkout = null;
          }),
          child: Text(l10n.topUpTryAgain),
        ),
        if (_onboarding)
          TextButton(onPressed: () => _finish(bought: false), child: Text(l10n.subContinueFree)),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.lang,
    required this.annual,
    required this.selected,
    required this.onTap,
  });

  final SubPlan plan;
  final String lang;
  final bool annual;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final badge = plan.badge(lang);
    final perMonth = annual ? plan.annualMonthlyCents : plan.monthlyCents;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: selected ? cs.primaryContainer.withValues(alpha: 0.35) : cs.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: selected ? cs.primary : cs.outlineVariant, width: selected ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(plan.name(lang), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                          if (badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(20)),
                              child: Text(badge, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: cs.onPrimary)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(l10n.subPricePerMonth(formatPrice(perMonth)),
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: cs.primary)),
                      if (annual)
                        Text(l10n.subPerYear(formatPrice(plan.annualCents)),
                            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.check_circle, size: 16, color: cs.primary),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              plan.listingLimit == null
                                  ? l10n.subListingsUnlimited
                                  : l10n.subListingsUpTo(plan.listingLimit!),
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: selected ? cs.primary : cs.outline),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, this.body, required this.action, required this.onAction});

  final IconData icon;
  final String title;
  final String? body;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(28),
      children: [
        const SizedBox(height: 40),
        Icon(icon, size: 56, color: cs.primary),
        const SizedBox(height: 20),
        Text(title,
            textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        if (body != null) ...[
          const SizedBox(height: 10),
          Text(body!, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
        ],
        const SizedBox(height: 28),
        Center(child: FilledButton(onPressed: onAction, child: Text(action))),
      ],
    );
  }
}
