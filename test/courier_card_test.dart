import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/Components/courier_card.dart';
import 'package:mambandamarket/api/courier_model.dart';
import 'package:mambandamarket/l10n/gen/app_localizations.dart';

Widget _page(Widget child) => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Column(children: [child])),
    );

final _json = {
  'request': {
    'id': 'r1',
    'reference': 'MB-10028',
    'status': 'accepted',
    'quoted_total_cents': 1500,
    'currency': 'XAF',
    'eta_days_min': 1,
    'eta_days_max': 2,
    'promise_by': '2026-12-03T10:00:00Z',
    'last_place_name': 'Akwa',
  },
  'carrier': {
    'id': 'c1',
    'name': 'Rapido Express',
    'logo_url': null,
    'description': 'Motorbike deliveries across Douala.',
    'city': 'Douala',
    'phone': '+237 699 00 00 00',
    'whatsapp': null,
  },
  'listing': {'id': 'l1', 'title': 'Samsung Galaxy A15', 'image_urls': <String>[]},
};

void main() {
  test('parses the courier payload, blank strings as absent', () {
    final c = ChatCourier.fromJson({
      ..._json,
      'carrier': {...(_json['carrier'] as Map), 'whatsapp': '  '},
    });
    expect(c.request.reference, 'MB-10028');
    expect(c.request.etaDaysMax, 2);
    expect(c.carrier!.whatsapp, isNull);
    expect(c.listing!.title, 'Samsung Galaxy A15');
  });

  testWidgets('shows the company, the facts and the actions', (tester) async {
    await tester.pumpWidget(_page(CourierCard(courier: ChatCourier.fromJson(_json))));
    expect(find.text('Your delivery'), findsOneWidget);
    expect(find.text('Rapido Express'), findsOneWidget);
    expect(find.textContaining('MB-10028'), findsOneWidget);
    expect(find.textContaining('Expected by'), findsOneWidget);
    expect(find.text('Last seen: Akwa'), findsOneWidget);
    expect(find.text('Track'), findsOneWidget);
    expect(find.text('Call'), findsOneWidget);
    expect(find.text('WhatsApp'), findsNothing);
    expect(find.text('Product'), findsOneWidget);
  });

  testWidgets('tapping the company opens its profile', (tester) async {
    await tester.pumpWidget(_page(CourierCard(courier: ChatCourier.fromJson(_json))));
    await tester.tap(find.text('Rapido Express'));
    await tester.pumpAndSettle();
    expect(find.text('Motorbike deliveries across Douala.'), findsOneWidget);
    expect(find.text('Delivery company · Douala'), findsOneWidget);
  });

  testWidgets('no carrier yet reads as Mambanda Delivery', (tester) async {
    await tester.pumpWidget(_page(CourierCard(
      courier: ChatCourier.fromJson({..._json, 'carrier': null}),
    )));
    expect(find.text('Mambanda Delivery'), findsOneWidget);
    expect(find.text('Call'), findsNothing);
  });
}
