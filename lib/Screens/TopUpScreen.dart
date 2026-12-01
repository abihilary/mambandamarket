import 'dart:async';

import 'package:flutter/material.dart';

import '../Components/safe_bottom.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/coins.dart';
import '../api/models.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';

enum _Stage { pick, wait, done, failed }

/// Buy a pack of coins with mobile money.
///
/// Pick a pack and a method, then approve the MoMo prompt on the phone. The
/// server credits the coins when MTN says the money arrived — from MTN's
/// callback, from the scheduler, or from this screen asking — and only once,
/// whichever comes first. Leaving the screen changes nothing.
///
/// Pops with `true` when coins were added, so the caller can reload.
class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  CoinWallet? _wallet;
  bool _loading = true;
  String? _loadError;

  int _pack = 1;
  String _method = 'mtn_momo';
  late final TextEditingController _number = TextEditingController(
    text: AuthService.instance.me.value?.profile?.phone ?? '',
  );

  _Stage _stage = _Stage.pick;
  bool _sending = false;
  String? _error;
  CoinTopup? _topup;
  Timer? _poll;
  int _polls = 0;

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
      final w = await CoinsRepository.instance.wallet();
      if (!mounted) return;
      setState(() {
        _wallet = w;
        _loading = false;
        _loadError = null;
        if (_pack >= w.config.packs.length)
          _pack = w.config.packs.isEmpty ? 0 : w.config.packs.length - 1;
      });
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

  String _methodName(String m) =>
      m == 'orange_money' ? 'Orange Money' : 'MTN MoMo';

  Future<void> _pay() async {
    final w = _wallet;
    if (w == null || w.config.packs.isEmpty || _sending) return;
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
      final t = await CoinsRepository.instance.startTopup(
        pack: w.config.packs[_pack].key,
        method: _method,
        msisdn: _number.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _sending = false;
        _topup = t;
        _stage = t.succeeded
            ? _Stage.done
            : t.isPending
            ? _Stage.wait
            : _Stage.failed;
      });
      if (t.isPending) _startPolling();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = switch (e.code) {
          'invalid_phone' => l10n.topUpErrorNumber,
          'coins_disabled' || 'coins_unavailable' => l10n.boostUnavailable,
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

  /// Every 3 s for the first minute, then every 10 s. The server asks MTN on
  /// each poll, so this is also what settles it when the callback is slow.
  void _startPolling() {
    _poll?.cancel();
    _polls = 0;
    void tick() {
      _poll = Timer(Duration(seconds: _polls < 20 ? 3 : 10), () async {
        _polls++;
        final t = _topup;
        if (t == null || !mounted) return;
        try {
          final now = await CoinsRepository.instance.topup(t.id);
          if (!mounted) return;
          if (now.succeeded) {
            setState(() {
              _topup = now;
              _stage = _Stage.done;
            });
            return;
          }
          if (!now.isPending) {
            setState(() {
              _topup = now;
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.topUpTitle),
        leading: _stage == _Stage.done
            ? CloseButton(onPressed: () => Navigator.pop(context, true))
            : null,
      ),
      body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _loadError != null
            ? _LoadFailed(
                message: _loadError!,
                onRetry: () {
                  setState(() => _loading = true);
                  _load();
                },
              )
            : switch (_stage) {
                _Stage.pick => _picker(context),
                _Stage.wait => _waiting(context),
                _Stage.done => _success(context),
                _Stage.failed => _failure(context),
              },
      ),
      bottomNavigationBar:
          _stage == _Stage.pick &&
              _wallet != null &&
              _wallet!.config.packs.isNotEmpty
          ? SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  _barSide(context),
                  8,
                  _barSide(context),
                  12,
                ),
                child: FilledButton(
                  onPressed: _sending ? null : _pay,
                  style: FilledButton.styleFrom(
                    backgroundColor: context.tokens.accentFill,
                    foregroundColor: context.tokens.onAccentFill,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: _sending
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.tokens.onAccentFill,
                          ),
                        )
                      : Text(
                          l10n.topUpPay(
                            formatPrice(
                              _wallet!.config.packs[_pack].priceCents,
                            ),
                          ),
                        ),
                ),
              ),
            )
          : null,
    );
  }

  Widget _picker(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final packs = _wallet!.config.packs;
    final methods = _wallet!.config.methods;
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 8, 16, safeBottom(context, 16)),
      children: [
        Text(
          l10n.topUpPick,
          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, c) {
            final w = (c.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (var i = 0; i < packs.length; i++)
                  SizedBox(
                    width: w,
                    child: _Choice(
                      selected: i == _pack,
                      onTap: () => setState(() => _pack = i),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.coinsCount(packs[i].coins),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          SizedBox(
                            height: 18,
                            child: packs[i].bonus > 0
                                ? Text(
                                    l10n.topUpBonus(packs[i].bonus),
                                    style: TextStyle(
                                      color: tokens.accentInk,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  )
                                : null,
                          ),
                          Text(
                            formatPrice(packs[i].priceCents),
                            style: TextStyle(color: cs.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        Text(
          l10n.topUpPayWith,
          style: TextStyle(
            color: cs.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final m in const ['mtn_momo', 'orange_money']) ...[
              Expanded(
                child: _Choice(
                  selected: _method == m,
                  enabled: methods.contains(m),
                  onTap: () => setState(() => _method = m),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: m == 'mtn_momo'
                              ? const Color(0xFFFFCC00)
                              : const Color(0xFFFF7900),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          m == 'mtn_momo' ? 'MTN' : 'OM',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppColors.onLime,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          methods.contains(m)
                              ? _methodName(m)
                              : '${_methodName(m)} · ${l10n.topUpOrangeSoon}',
                          maxLines: 2,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (m == 'mtn_momo') const SizedBox(width: 10),
            ],
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _number,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: l10n.topUpNumber,
            hintText: '677 12 34 56',
            prefixText: '+237 ',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: TextStyle(color: cs.error)),
        ],
      ],
    );
  }

  Widget _waiting(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 72,
              height: 72,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                color: context.tokens.accentInk,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.topUpApproveTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.topUpApproveBody(_methodName(_topup?.method ?? _method)),
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant, height: 1.4),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.topUpLeave,
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.topUpBackToWallet),
            ),
          ],
        ),
      ),
    );
  }

  Widget _success(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final t = _topup!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: tokens.accentFill,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 40,
                color: tokens.onAccentFill,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.topUpDone(t.total),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.topUpReceipt(t.receipt),
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
            if (t.sandbox) ...[
              const SizedBox(height: 6),
              Text(
                l10n.topUpSandbox,
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.error, fontSize: 12),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: tokens.accentFill,
                foregroundColor: tokens.onAccentFill,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
              ),
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.topUpBackToWallet),
            ),
          ],
        ),
      ),
    );
  }

  Widget _failure(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 56, color: cs.error),
            const SizedBox(height: 16),
            Text(
              l10n.topUpFailed,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            if ((_topup?.failureReason ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                _topup!.failureReason!,
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => setState(() {
                _stage = _Stage.pick;
                _topup = null;
              }),
              child: Text(l10n.topUpTryAgain),
            ),
          ],
        ),
      ),
    );
  }
}

/// A selectable tile: lime outline when chosen, muted when not on offer.
class _Choice extends StatelessWidget {
  const _Choice({
    required this.selected,
    required this.onTap,
    required this.child,
    this.enabled = true,
    this.padding = const EdgeInsets.all(14),
  });

  final bool selected;
  final bool enabled;
  final VoidCallback onTap;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: selected ? cs.surfaceContainerHigh : cs.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: selected ? tokens.accentInk : cs.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class _LoadFailed extends StatelessWidget {
  const _LoadFailed({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: onRetry, child: Text(context.l10n.retry)),
        ],
      ),
    ),
  );
}

/// The bottom button lines up with the form above it on wide screens.
double _barSide(BuildContext context) {
  final w = MediaQuery.sizeOf(context).width;
  return w > Breakpoints.form + 32 ? (w - Breakpoints.form) / 2 : 16;
}
