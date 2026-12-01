import 'package:flutter/material.dart';

import '../api/coins.dart';
import '../api/location_service.dart';
import '../api/models.dart';
import '../api/remote_config.dart';
import '../l10n/l10n.dart';
import 'ItemCard.dart';
import 'listing_photo.dart';

/// Listings whose sellers paid for a Home feature, and nothing at all when
/// there are none (or coins are off, or the server predates them).
class FeaturedRail extends StatelessWidget {
  const FeaturedRail({
    super.key,
    required this.onOpen,
    this.categories = const [],
  });

  final void Function(Listing) onOpen;
  final List<Category> categories;

  static final ValueNotifier<List<Listing>> items = ValueNotifier(const []);

  /// Never throws — see CoinsRepository.featured.
  static Future<void> load() async {
    if (!RemoteConfig.instance.coinsEnabled) {
      items.value = const [];
      return;
    }
    final here = LocationService.instance.cached;
    items.value = await CoinsRepository.instance.featured(
      lat: here?.lat,
      lng: here?.lng,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Listing>>(
      valueListenable: items,
      builder: (context, list, _) {
        if (list.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                context.l10n.homeFeatured,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final item in list)
                    Padding(
                      key: ValueKey(item.id),
                      padding: const EdgeInsets.only(right: 12),
                      child: Builder(
                        builder: (context) {
                          final card = cardText(
                            context,
                            item,
                            categories,
                            withSpec: false,
                          );
                          return ItemCard(
                            imageUrl: item.primaryImageUrl,
                            title: item.title,
                            price: card.price,
                            priceTail: card.priceTail,
                            badge: card.badge,
                            sponsored: true,
                            highlighted: item.highlighted,
                            location: item.city,
                            distanceMeters: item.distanceMeters,
                            isCompact: true,
                            photoShape: PhotoShape.rail,
                            onTap: () => onOpen(item),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
