import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../api/auth_service.dart';

/// A way out for a screen that may be the only one on the stack.
///
/// Sign-in and the seller steps open their next screen with
/// `pushNamedAndRemoveUntil(..., (_) => false)`, so the subscription, seller
/// and business setup screens are often the app's root: the AppBar has nothing
/// to go back to, draws no arrow, and the only way on was forward (paying,
/// filling the form). On the web and the iPhone home-screen app there is no
/// system back gesture either.
///
/// Returns null when there is something to go back to, so the AppBar keeps its
/// usual back arrow. Otherwise a close button that goes to [to] (the home feed
/// by default), or runs [onExit].
Widget? exitLeading(BuildContext context, {String to = '/home', VoidCallback? onExit}) {
  if (Navigator.of(context).canPop()) return null;
  return IconButton(
    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
    icon: const Icon(Icons.close),
    onPressed: onExit ?? () => Navigator.of(context).pushNamedAndRemoveUntil(to, (_) => false),
  );
}

/// Where a signed-out person lands: the phone app opens on Welcome, the web
/// app lets visitors browse the feed (see SplashScreen).
String get signedOutHome => kIsWeb ? '/home' : '/welcome';

/// Leave a step that cannot be skipped (choosing a role creates the profile):
/// sign out and go back to the start, rather than into an app with no profile.
Future<void> exitBySigningOut(BuildContext context) async {
  final nav = Navigator.of(context);
  await AuthService.instance.signOut();
  nav.pushNamedAndRemoveUntil(signedOutHome, (_) => false);
}
