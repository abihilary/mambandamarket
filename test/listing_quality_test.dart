import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:mambandamarket/Components/ItemCard.dart';
import 'package:mambandamarket/Components/ItemDetailScreen.dart';
import 'package:mambandamarket/Components/listing_example_sheet.dart';
import 'package:mambandamarket/Components/photo_editor.dart';
import 'package:mambandamarket/api/listing_examples.dart';
import 'package:mambandamarket/api/listing_guide.dart';
import 'package:mambandamarket/api/models.dart';
import 'package:mambandamarket/l10n/gen/app_localizations.dart';
import 'package:mambandamarket/theme/app_tokens.dart';

/// A 1×1 transparent PNG, so local-photo providers have something to decode.
final _png = Uint8List.fromList(const [
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x63,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
]);

Widget _app(Widget home, {Locale locale = const Locale('en')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  theme: ThemeData(extensions: [AppTokens.light]),
  home: home,
);

const _draft = Listing(
  id: 'preview',
  sellerId: 'me',
  title: 'iPhone 12 · 128 GB',
  description: 'Works well.',
  priceCents: 210000,
  categorySlug: 'phones',
  condition: 'Used',
  sellerName: 'Awa',
);

void main() {
  group('adjustMatrix', () {
    test('leaves the photo alone at the neutral settings', () {
      expect(adjustMatrix(0, 1), [
        1, 0, 0, 0, 0, //
        0, 1, 0, 0, 0, //
        0, 0, 1, 0, 0, //
        0, 0, 0, 1, 0, //
      ]);
    });

    test('brightness shifts and contrast scales around mid-grey', () {
      final brighter = adjustMatrix(0.2, 1);
      expect(brighter[4], closeTo(51, 0.001));
      final punchier = adjustMatrix(0, 1.5);
      expect(punchier[0], 1.5);
      // Mid-grey (127.5) stays mid-grey.
      expect(127.5 * punchier[0] + punchier[4], closeTo(127.5, 0.001));
      // Alpha is never touched.
      expect(punchier.sublist(15), [0, 0, 0, 1, 0]);
    });
  });

  testWidgets('the preview is the item page with the publish bar instead of '
      'the buyer actions', (tester) async {
    var published = false;
    await tester.pumpWidget(
      _app(
        ItemDetailScreen.preview(
          listing: _draft,
          images: [MemoryImage(_png), MemoryImage(_png)],
          bar: FilledButton(
            onPressed: () => published = true,
            child: const Text('Publish now'),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('iPhone 12 · 128 GB'), findsWidgets);
    expect(find.text('Works well.'), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget);
    // Nothing that would act on a listing that does not exist yet.
    expect(find.byIcon(Icons.share), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNothing);
    expect(find.byIcon(Icons.flag_outlined), findsNothing);
    expect(find.byIcon(Icons.chat_bubble_outline), findsNothing);

    await tester.tap(find.text('Publish now'));
    expect(published, isTrue);
  });

  group('example comparison', () {
    final example = exampleFor(
      const [Category(slug: 'phones', label: 'Phones')],
      'phones',
      ListingGuide.empty,
      const Locale('en'),
    );

    Widget view() => Scaffold(
      body: ListingExampleView(
        example: example,
        exampleListing: example.asListing('phones'),
        draft: _draft,
        draftPhotos: [MemoryImage(_png)],
        fields: const [],
        guide: ListingGuide.empty,
        categoryLabel: 'Phones',
      ),
    );

    testWidgets('narrow: the example sits above the draft in each section', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(view()));

      // .last: the title section; the feed cards above carry them too.
      final good = tester.getTopLeft(find.text(example.title).last);
      final mine = tester.getTopLeft(find.text(_draft.title).last);
      expect(good.dy, lessThan(mine.dy));
      expect(good.dx, closeTo(mine.dx, 2));
      expect(find.text('Example'), findsWidgets);
      expect(find.text('Your draft'), findsWidgets);
    });

    testWidgets('the feed pair: two home cards at the home grid width', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(view()));

      final cards = find.byType(ItemCard);
      expect(cards, findsNWidgets(2));
      final a = tester.getRect(cards.at(0));
      final b = tester.getRect(cards.at(1));
      // 400 - 2×16 padding = 368: two columns of (368 - 14) / 2.
      expect(a.width, closeTo(177, 0.5));
      expect(b.width, closeTo(a.width, 0.01));
      expect(a.top, b.top);
      expect(b.left - a.right, closeTo(14, 0.5));
      expect(find.text('In the feed'.toUpperCase()), findsOneWidget);
    });

    testWidgets('a draft without photos says so on its card', (tester) async {
      tester.view.physicalSize = const Size(400, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: ListingExampleView(
              example: example,
              exampleListing: example.asListing('phones'),
              draft: _draft,
              draftPhotos: const [],
              fields: const [],
              guide: ListingGuide.empty,
              categoryLabel: 'Phones',
            ),
          ),
        ),
      );
      expect(find.text('No cover photo yet'), findsOneWidget);
    });

    testWidgets('wide: the two sit side by side', (tester) async {
      tester.view.physicalSize = const Size(900, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(view(), locale: const Locale('fr')));

      // .last: the title section; the feed cards above carry them too.
      final good = tester.getTopLeft(find.text(example.title).last);
      final mine = tester.getTopLeft(find.text(_draft.title).last);
      expect(good.dy, closeTo(mine.dy, 2));
      expect(good.dx, lessThan(mine.dx));
      expect(find.text('Votre brouillon'), findsWidgets);
    });
  });

  testWidgets('the editor offers crop, light, and AI marked coming soon', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        ListingPhotoEditor(source: XFile.fromData(_png, name: 'p.png')),
        locale: const Locale('fr'),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();

    expect(find.text('Recadrer et pivoter'), findsOneWidget);
    expect(find.text('Carré'), findsOneWidget);
    expect(find.text('Retouche IA'), findsOneWidget);
    expect(find.text('Bientôt'), findsOneWidget);
    final removeBg = tester.widget<OutlinedButton>(
      find.ancestor(
        of: find.text('Supprimer l’arrière-plan'),
        matching: find.byWidgetPredicate((w) => w is OutlinedButton),
      ),
    );
    expect(removeBg.onPressed, isNull);
  });
}
