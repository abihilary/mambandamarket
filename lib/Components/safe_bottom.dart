import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Bottom padding for a sheet or the end of a scroll: clear of the keyboard
/// when it is up, clear of the system navigation bar when it is not.
///
/// The app draws edge-to-edge (targetSdk 35+ forces it), so the gesture bar or
/// the three-button bar sits *over* the bottom of every screen. `viewInsets`
/// is the keyboard only — a sheet padded with it alone puts its button under
/// the bar on phones like the Galaxy Ultra. The keyboard's inset is measured
/// from the screen's bottom edge and already covers the bar, so the two are
/// not added: whichever is taller wins.
double safeBottom(BuildContext context, [double extra = 20]) {
  final insets = MediaQuery.viewInsetsOf(context).bottom;
  final bar = MediaQuery.viewPaddingOf(context).bottom;
  return math.max(insets, bar) + extra;
}

/// Height of the system navigation bar, read from the window rather than from
/// the nearest `MediaQuery`.
///
/// Inside a `Scaffold` that has a `bottomNavigationBar` — every tab of the
/// shell — Flutter strips the bottom inset from the body's `MediaQuery`,
/// `viewPadding` included, so `MediaQuery.viewPaddingOf` reads 0 there. Two
/// widgets that both mean "this far above the system bar" then disagree by the
/// bar's height: 48dp on a phone with three-button navigation, about 24dp with
/// gestures. That is how the scroll-to-top button landed on the Ship button on
/// some phones and not others. Anything positioned against the physical
/// bottom of the screen measures from here instead.
double systemBarInset(BuildContext context) {
  final view = View.of(context);
  return view.viewPadding.bottom / view.devicePixelRatio;
}
