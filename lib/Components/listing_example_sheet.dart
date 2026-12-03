import 'package:flutter/foundation.dart' show Uint8List;
import 'package:flutter/material.dart';

import '../api/listing_attributes.dart';
import '../api/listing_examples.dart';
import '../api/listing_guide.dart';
import '../api/listing_presentation.dart';
import '../api/models.dart';
import '../l10n/l10n.dart';
import '../theme/app_tokens.dart';
import 'ItemCard.dart';
import 'listing_details.dart';

/// The category's model listing next to the seller's draft, section by
/// section: photos, title, price, description, details. Side by side when
/// there is room, else the example above the draft in each section.
///
/// The details on both sides go through the item page's own [DetailsTable],
/// so the example's labels and option names are the ones buyers read.
Future<void> showListingExample(
  BuildContext context, {
  required ResolvedExample example,
  required Listing exampleListing,
  required Listing draft,
  required List<ImageProvider> draftPhotos,
  required List<AttrField> fields,
  required ListingGuide guide,
  required String categoryLabel,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 1,
      builder: (ctx, scroll) => ListingExampleView(
        scrollController: scroll,
        example: example,
        exampleListing: exampleListing,
        draft: draft,
        draftPhotos: draftPhotos,
        fields: fields,
        guide: guide,
        categoryLabel: categoryLabel,
      ),
    ),
  );
}

class ListingExampleView extends StatelessWidget {
  final ScrollController? scrollController;
  final ResolvedExample example;
  final Listing exampleListing;
  final Listing draft;
  final List<ImageProvider> draftPhotos;
  final List<AttrField> fields;
  final ListingGuide guide;
  final String categoryLabel;

  /// Two columns at or above this width.
  static const sideBySideWidth = 600.0;

  const ListingExampleView({
    super.key,
    this.scrollController,
    required this.example,
    required this.exampleListing,
    required this.draft,
    required this.draftPhotos,
    required this.fields,
    required this.guide,
    required this.categoryLabel,
  });

  /// [listing] as the home feed's own card, with the feed's own price, spec
  /// line and badge, so the seller compares like with like. [photo] null:
  /// the draft has no cover yet, and the card says so where the photo goes.
  Widget _feedCard(
    BuildContext context,
    Listing listing,
    ImageProvider? photo,
    String? city,
  ) {
    final l10n = context.l10n;
    final price = priceLine(listing, guide, l10n, compact: true);
    final spec = specParts(
      listing,
      fields,
      guide,
      l10n,
      Localizations.localeOf(context),
    ).join(' \u00b7 ');
    final unpriced =
        listing.priceCents <= 0 &&
        const {'fixed', 'from', 'hourly', 'daily'}.contains(listing.priceMode);
    final card = ItemCard(
      imageUrl: '',
      image: photo ?? MemoryImage(_transparentPng),
      title: listing.title.isEmpty ? l10n.exampleNotYet : listing.title,
      price: unpriced ? '\u2014' : price.main,
      priceTail: unpriced ? null : price.tail,
      specLine: spec.isEmpty ? null : spec,
      badge: switch (listing.kind) {
        'service' => l10n.listingKindService,
        'job' => l10n.listingKindJob,
        _ => listing.priceMode == 'free' ? l10n.priceFree : null,
      },
      location: city,
    );
    if (photo != null) return card;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Stack(
      children: [
        card,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: AspectRatio(
            aspectRatio: 1,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_a_photo_outlined, color: muted),
                    const SizedBox(height: 6),
                    Text(
                      l10n.exampleNoCover,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onSurfaceVariant;
    final exampleDetails = ListingDetails.of(
      exampleListing,
      fields,
      guide,
      l10n,
      locale,
    );
    final draftDetails = ListingDetails.of(draft, fields, guide, l10n, locale);
    final examplePrice = priceLine(exampleListing, guide, l10n);
    final draftPrice = priceLine(draft, guide, l10n);
    final empty = Text(
      l10n.exampleNotYet,
      style: TextStyle(fontSize: 13, color: muted, fontStyle: FontStyle.italic),
    );

    Widget priceText(({String main, String? tail, bool negotiableChip}) p) =>
        Text(
          [p.main, if (p.tail != null) p.tail].join(' '),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        );

    final sections = <_Section>[
      _Section(
        title: l10n.createPhotos,
        example: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.exampleCoverCaption,
              style: TextStyle(fontSize: 13, color: muted),
            ),
            const SizedBox(height: 8),
            _PhotoTips(tips: example.photoTips, locale: locale),
          ],
        ),
        draft: draftPhotos.isEmpty ? empty : _PhotoStrip(photos: draftPhotos),
      ),
      _Section(
        title: l10n.createListingTitle,
        example: Text(
          example.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        draft: draft.title.isEmpty
            ? empty
            : Text(
                draft.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
      if (example.example.price != null)
        _Section(
          title: l10n.examplePrice,
          example: priceText(examplePrice),
          draft:
              draft.priceCents <= 0 &&
                  const {
                    'fixed',
                    'from',
                    'hourly',
                    'daily',
                  }.contains(draft.priceMode)
              ? empty
              : priceText(draftPrice),
        ),
      _Section(
        title: l10n.createDescription,
        example: Text(
          example.description,
          style: const TextStyle(fontSize: 14, height: 1.4),
        ),
        draft: (draft.description ?? '').isEmpty
            ? empty
            : Text(
                draft.description!,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
      ),
      if (!exampleDetails.isEmpty || !draftDetails.isEmpty)
        _Section(
          title: l10n.detailDetails,
          example: exampleDetails.isEmpty
              ? empty
              : DetailsTable(details: exampleDetails),
          draft: draftDetails.isEmpty
              ? empty
              : DetailsTable(details: draftDetails),
        ),
    ];

    final city = draft.city ?? draft.sellerCity;

    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= sideBySideWidth;
        return ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          children: [
            Text(
              l10n.exampleTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              categoryLabel.isEmpty
                  ? l10n.exampleIntroGeneric
                  : l10n.exampleIntro(categoryLabel),
              style: TextStyle(fontSize: 13, color: muted),
            ),
            const SizedBox(height: 16),
            _sectionTitle(l10n.exampleFeed, muted),
            const SizedBox(height: 12),
            _FeedPair(
              width: c.maxWidth - 32,
              example: _feedCard(
                context,
                exampleListing,
                AssetImage(example.photoAsset),
                city,
              ),
              draft: _feedCard(
                context,
                draft,
                draftPhotos.isEmpty ? null : draftPhotos.first,
                city,
              ),
            ),
            const SizedBox(height: 8),
            if (wide)
              Row(
                children: [
                  Expanded(child: _Label(text: l10n.exampleGood, good: true)),
                  const SizedBox(width: 16),
                  Expanded(child: _Label(text: l10n.exampleYours, good: false)),
                ],
              ),
            for (final s in sections) ...[
              const SizedBox(height: 16),
              _sectionTitle(s.title, muted),
              const Divider(height: 12),
              if (wide)
                // Top-aligned rather than equal height: IntrinsicHeight
                // cannot measure the cover frame's LayoutBuilder.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _Panel(good: true, child: s.example)),
                    const SizedBox(width: 16),
                    Expanded(child: _Panel(good: false, child: s.draft)),
                  ],
                )
              else ...[
                _Label(text: l10n.exampleGood, good: true),
                const SizedBox(height: 4),
                _Panel(good: true, child: s.example),
                const SizedBox(height: 8),
                _Label(text: l10n.exampleYours, good: false),
                const SizedBox(height: 4),
                _Panel(good: false, child: s.draft),
              ],
            ],
          ],
        );
      },
    );
  }
}

Widget _sectionTitle(String text, Color color) => Text(
  text.toUpperCase(),
  style: TextStyle(
    fontSize: 12,
    letterSpacing: 0.6,
    fontWeight: FontWeight.w700,
    color: color,
  ),
);

/// The example's card and the draft's, each exactly as wide as a card in the
/// home grid at this width (same column count, same 14 px gutter), so the
/// pair reads as two neighbours in the feed.
class _FeedPair extends StatelessWidget {
  final double width;
  final Widget example;
  final Widget draft;

  const _FeedPair({
    required this.width,
    required this.example,
    required this.draft,
  });

  static const gutter = 14.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final n = ItemCard.columnsFor(width);
    final tile = (width - gutter * (n - 1)) / n;
    Widget column(Widget label, Widget card) => SizedBox(
      width: tile,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [label, const SizedBox(height: 6), card],
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        column(_Label(text: l10n.exampleGood, good: true), example),
        const SizedBox(width: gutter),
        column(_Label(text: l10n.exampleYours, good: false), draft),
      ],
    );
  }
}

/// A 1x1 transparent PNG: the draft card's photo while it has none, so the
/// card shows its own empty-photo colour.
final _transparentPng = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, //
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00, //
  0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00, //
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49, //
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

class _Section {
  final String title;
  final Widget example;
  final Widget draft;

  const _Section({
    required this.title,
    required this.example,
    required this.draft,
  });
}

class _Label extends StatelessWidget {
  final String text;
  final bool good;

  const _Label({required this.text, required this.good});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(
          good ? Icons.star_outline : Icons.edit_note,
          size: 16,
          color: good ? context.tokens.accentInk : scheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: good ? context.tokens.accentInk : scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _Panel extends StatelessWidget {
  final bool good;
  final Widget child;

  const _Panel({required this.good, required this.child});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: good
            ? context.tokens.accentFill.withValues(alpha: 0.14)
            : scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: good
            ? Border.all(
                color: context.tokens.accentFill.withValues(alpha: 0.6),
              )
            : null,
      ),
      child: child,
    );
  }
}

/// The shot list as framing advice, numbered like the photo tiles.
class _PhotoTips extends StatelessWidget {
  final List<GuideTip> tips;
  final Locale locale;

  const _PhotoTips({required this.tips, required this.locale});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < tips.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  i == 0 ? Icons.crop_square : Icons.photo_camera_outlined,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${i + 1}. ${tips[i].text(locale)}',
                    style: const TextStyle(fontSize: 13, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _PhotoStrip extends StatelessWidget {
  final List<ImageProvider> photos;

  const _PhotoStrip({required this.photos});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final p in photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image(image: p, width: 64, height: 64, fit: BoxFit.cover),
          ),
      ],
    );
  }
}
