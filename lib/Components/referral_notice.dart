import 'package:flutter/material.dart';

import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/repositories.dart';
import '../l10n/l10n.dart';

/// Shows what a brand-new account should hear about referrals, once, from the
/// main shell — the screen every new account lands on, whichever way it signed
/// up (email, Google natively, Google through a browser, or the web, where the
/// OAuth return reloads the page and no auth screen is left to say anything).
///
/// * "Invited by Bernard" — the sign-up already claimed the code from the
///   invite link. Nothing to do, so a snackbar, not a screen.
/// * "Have a referral code?" — a Google sign-up that arrived without one. A
///   sheet, dismissible, with Skip: it must never stand between someone and
///   the app they just joined.
class ReferralNoticeListener {
  ReferralNoticeListener(this._context);

  final BuildContext _context;
  bool _showing = false;

  void attach() {
    AuthService.instance.referralNotice.addListener(_onNotice);
    // A notice set before the shell existed (the usual case).
    WidgetsBinding.instance.addPostFrameCallback((_) => _onNotice());
  }

  void detach() {
    AuthService.instance.referralNotice.removeListener(_onNotice);
  }

  Future<void> _onNotice() async {
    final notice = AuthService.instance.referralNotice.value;
    if (notice == null || _showing || !_context.mounted) return;
    // Only from the top of the stack: the subscription step or a pushed
    // listing should not have a sheet thrown over it. The shell checks again
    // when it is back on top (see [retry]).
    if (!(ModalRoute.of(_context)?.isCurrent ?? true)) return;
    AuthService.instance.referralNotice.value = null;
    switch (notice) {
      case ReferralNoticeInvited(:final referrerName):
        final l10n = _context.l10n;
        ScaffoldMessenger.maybeOf(_context)?.showSnackBar(SnackBar(
          content: Text(referrerName == null
              ? l10n.inviteReferredBy
              : l10n.referralInvitedBy(referrerName)),
        ));
      case ReferralNoticeAsk():
        _showing = true;
        try {
          await showModalBottomSheet<void>(
            context: _context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (_) => const ReferralCodeSheet(),
          );
        } finally {
          _showing = false;
        }
    }
  }

  /// Call when the shell may have come back to the top of the stack.
  void retry() => _onNotice();
}

/// The optional code step, as a sheet.
class ReferralCodeSheet extends StatefulWidget {
  const ReferralCodeSheet({super.key});

  @override
  State<ReferralCodeSheet> createState() => _ReferralCodeSheetState();
}

class _ReferralCodeSheetState extends State<ReferralCodeSheet> {
  final _controller = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _controller.text.trim();
    if (code.isEmpty) return Navigator.pop(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ReferralsRepository.instance.apply(code);
      await AuthService.instance.clearPendingReferral();
      if (!mounted) return;
      final l10n = context.l10n;
      final messenger = ScaffoldMessenger.maybeOf(context);
      Navigator.pop(context);
      messenger?.showSnackBar(SnackBar(content: Text(l10n.inviteFriendsCodeSaved)));
    } on ApiException catch (e) {
      // A wrong code is said out loud, in place, so it can be fixed or skipped.
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = e.message;
      });
    } catch (_) {
      // Offline: park it; the next launch claims it.
      await AuthService.instance.stashReferralCode(code);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.referralHeading,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(l10n.referralBody,
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: false,
              enabled: !_busy,
              textCapitalization: TextCapitalization.characters,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: l10n.referralCodeOptional,
                hintText: l10n.referralCodeHint,
                errorText: _error,
                prefixIcon: const Icon(Icons.confirmation_number_outlined),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _busy ? null : () => Navigator.pop(context),
                    child: Text(l10n.referralSkip),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _busy ? null : _submit,
                    child: _busy
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : Text(l10n.referralContinue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
