import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../Screens/ShipmentsScreen.dart' show ShipmentDetailScreen;
import '../api/courier_model.dart';
import '../api/models.dart' show formatPrice;
import '../api/open_link.dart';
import '../api/shipping_model.dart' show etaText, shippingStatusLabel;
import '../l10n/l10n.dart';
import '../navigation.dart' show openSharedListing;

/// In a chat about a product the buyer asked us to deliver: who is carrying
/// it, where it stands, and the ways to act on it — track, call, see the
/// product, see the company.
class CourierCard extends StatelessWidget {
  const CourierCard({super.key, required this.courier});
  final ChatCourier courier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final r = courier.request;
    final c = courier.carrier;
    final locale = Localizations.localeOf(context).toString();
    final day = DateFormat.MMMd(locale);

    final facts = <String>[
      if (r.reference != null) r.reference!,
      if (r.quotedTotalCents != null)
        formatPrice(r.quotedTotalCents!, currency: r.currency),
      if (r.deliveredAt != null)
        l10n.chatCourierDeliveredOn(day.format(r.deliveredAt!))
      else if (r.promiseBy != null)
        l10n.chatCourierPromise(day.format(r.promiseBy!))
      else if (etaText(l10n, r.etaDaysMin, r.etaDaysMax).isNotEmpty)
        etaText(l10n, r.etaDaysMin, r.etaDaysMax),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(10, 6, 10, 2),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: c == null ? null : () => showCourierProfile(context, c),
            child: Row(
              children: [
                CourierLogo(company: c, size: 38),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.chatCourierTitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              c?.name ?? l10n.chatCourierHouse,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (c != null)
                            Icon(
                              Icons.chevron_right,
                              size: 18,
                              color: cs.onSurfaceVariant,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    shippingStatusLabel(l10n, r.status),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: cs.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (facts.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              facts.join('  ·  '),
              style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant),
            ),
          ],
          if (r.lastPlaceName != null && r.deliveredAt == null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                l10n.chatCourierLastPlace(r.lastPlaceName!),
                style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
              ),
            ),
          const SizedBox(height: 2),
          Wrap(
            spacing: 4,
            children: [
              _Action(
                icon: Icons.local_shipping_outlined,
                label: l10n.chatCourierTrack,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ShipmentDetailScreen(id: r.id),
                  ),
                ),
              ),
              if (c?.phone != null)
                _Action(
                  icon: Icons.call_outlined,
                  label: l10n.chatCourierCall,
                  onTap: () => _call(c!.phone!),
                ),
              if (c?.whatsapp != null)
                _Action(
                  icon: Icons.chat_outlined,
                  label: 'WhatsApp',
                  onTap: () => _whatsapp(c!.whatsapp!),
                ),
              if (courier.listing != null)
                _Action(
                  icon: Icons.shopping_bag_outlined,
                  label: l10n.chatCourierProduct,
                  onTap: () => openSharedListing(courier.listing!.id),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TextButton.icon(
    onPressed: onTap,
    icon: Icon(icon, size: 16),
    label: Text(label, style: const TextStyle(fontSize: 12.5)),
    style: TextButton.styleFrom(
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8),
    ),
  );
}

/// The company's logo, or its initial on a tinted circle when it has none.
class CourierLogo extends StatelessWidget {
  const CourierLogo({super.key, required this.company, this.size = 40});
  final CourierCompany? company;
  final double size;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: cs.primaryContainer,
      child: company == null
          ? Icon(
              Icons.local_shipping_outlined,
              size: size * .5,
              color: cs.onPrimaryContainer,
            )
          : Text(
              company!.name.isEmpty
                  ? '?'
                  : company!.name.characters.first.toUpperCase(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: size * .42,
                color: cs.onPrimaryContainer,
              ),
            ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * .28),
      child: company?.logoUrl == null
          ? fallback
          : CachedNetworkImage(
              imageUrl: company!.logoUrl!,
              width: size,
              height: size,
              fit: BoxFit.cover,
              placeholder: (_, _) => fallback,
              errorWidget: (_, _, _) => fallback,
            ),
    );
  }
}

/// The company's profile: banner, logo, who they are, how to reach them.
Future<void> showCourierProfile(BuildContext context, CourierCompany c) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) {
      final l10n = context.l10n;
      final cs = Theme.of(context).colorScheme;
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (c.bannerUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 3,
                    child: CachedNetworkImage(
                      imageUrl: c.bannerUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) =>
                          Container(color: cs.surfaceContainerHighest),
                    ),
                  ),
                ),
              const SizedBox(height: 14),
              Row(
                children: [
                  CourierLogo(company: c, size: 56),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          c.city == null
                              ? l10n.chatCourierCompany
                              : '${l10n.chatCourierCompany} · ${c.city}',
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (c.description != null) ...[
                const SizedBox(height: 14),
                Text(c.description!, style: const TextStyle(height: 1.4)),
              ],
              const SizedBox(height: 18),
              if (c.phone == null && c.whatsapp == null)
                Text(
                  l10n.chatCourierNoContact,
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
              Row(
                children: [
                  if (c.phone != null)
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _call(c.phone!),
                        icon: const Icon(Icons.call_outlined),
                        label: Text(l10n.chatCourierCall),
                      ),
                    ),
                  if (c.phone != null && c.whatsapp != null)
                    const SizedBox(width: 10),
                  if (c.whatsapp != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _whatsapp(c.whatsapp!),
                        icon: const Icon(Icons.chat_outlined),
                        label: const Text('WhatsApp'),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

void _call(String phone) =>
    openExternal(Uri(scheme: 'tel', path: phone.replaceAll(' ', '')));
void _whatsapp(String number) => openExternal(
  Uri.parse('https://wa.me/${number.replaceAll(RegExp(r'\D'), '')}'),
);
