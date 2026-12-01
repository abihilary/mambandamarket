import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';
import 'safe_bottom.dart';

/// Where the shipping button's bottom edge sits, measured up from the bottom
/// of the screen.
///
/// The bar is 68 tall and the publish disc (radius 28) is centred on its top
/// edge, so the disc reaches 96 above the system bar. The button starts 8
/// above that. At 80 it overlapped the disc by 16, which only stayed hidden
/// while the label was short — at a large font size "Ship for me" ran under
/// the disc.
double shippingButtonBottom(BuildContext context) => systemBarInset(context) + 104;

/// Bottom clearance a feed showing the shipping button must reserve, and the
/// height above which anything else floating in that corner must sit: the
/// button's top edge (48 tall) plus a margin.
///
/// Measured with [systemBarInset], never `MediaQuery.viewPaddingOf`: the tabs
/// live inside the shell's Scaffold, which zeroes viewPadding for its body,
/// while the button itself is positioned from outside it. The two used to
/// disagree by the height of the system bar, and on a three-button phone the
/// scroll-to-top button sat on top of this one.
///
/// Beside the desktop sidebar there is neither: Ship lives in the sidebar.
double shippingButtonClearance(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= Breakpoints.wide
        ? 32
        : shippingButtonBottom(context) + 48 + 12;

/// The way in to asking us to ship something.
///
/// Three deliberate choices, all of them about not fighting what is already on
/// the screen:
///
///   * **Not lime.** `tokens.accentFill` is the publish disc's whole identity —
///     the lime circle is how you post. A second lime object sixteen pixels
///     away would make both of them mean less.
///   * **A lorry, chosen deliberately.** `category_icons.dart` maps the same
///     glyph to the Vehicles branch and order fulfilment uses it too, so it is
///     not unique to this — but it is what people read as "shipping" without
///     being told, and that matters more here than the collision does.
///   * **Words at rest.** Nothing in this app has ever mentioned shipping, so
///     a bare icon in the corner is a thing nobody taps. It keeps its label
///     until the feed starts moving, then collapses rather than disappearing,
///     so it is still there when they stop.
class ShippingButton extends StatelessWidget {
  const ShippingButton({super.key, required this.extended, required this.onPressed});

  final bool extended;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      elevation: 3,
      color: scheme.surfaceContainerHigh,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      shape: StadiumBorder(
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: SizedBox(
            height: 48,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: extended ? 16 : 13),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_shipping_outlined,
                      size: 22, color: context.tokens.accentInk),
                  if (extended) ...[
                    const SizedBox(width: 8),
                    Text(
                      context.l10n.shipFabLabel,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
