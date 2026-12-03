import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/api/places.dart';

void main() {
  group('Map 0 quotes', () {
    test('a quote answer parses options, badges, promise and discount', () {
      final q = DeliveryQuote.fromJson({
        'currency': 'XAF',
        'from': {'place': {'id': 'p1', 'kind': 'quarter', 'name': 'Akwa'}, 'address_id': 'a1', 'label': 'Akwa', 'source': 'store'},
        'to': {'place': {'id': 'p2', 'kind': 'quarter', 'name': 'Bonapriso'}, 'label': 'Bonapriso', 'source': 'address'},
        'size_key': 'small_box',
        'quotable': true,
        'manual_quote': false,
        'options': [
          {
            'key': 'c1:express', 'kind': 'carrier', 'carrier_id': 'c1', 'carrier_name': 'OLA TRANS',
            'service_level': 'express', 'service_name': 'Express', 'quotable': true, 'price_cents': 2500,
            'breakdown': {'delivery_cents': 2000, 'pickup_cents': 1000, 'cod_fee_cents': 0, 'discount_cents': 500},
            'promise_label': 'Today by 18:00', 'badges': ['recommended', 'fastest'],
            'discount': {'id': 'd1', 'label': 'OLA TRANS client discount'},
          },
          {'key': 'desk:standard', 'kind': 'desk', 'carrier_name': 'Mambanda Delivery', 'service_level': 'standard', 'quotable': true, 'price_cents': 1500},
          {'key': 'c2:standard', 'kind': 'carrier', 'carrier_id': 'c2', 'carrier_name': 'X', 'quotable': false, 'price_cents': 0},
          'junk',
        ],
      });
      expect(q.from.source, 'store');
      expect(q.from.place?.name, 'Akwa');
      expect(q.sizeKey, 'small_box');
      expect(q.options.length, 3);
      expect(q.priced.map((o) => o.key), ['c1:express', 'desk:standard']);
      final top = q.priced.first;
      expect(top.isCarrier, isTrue);
      expect(top.promiseLabel, 'Today by 18:00');
      expect(top.badges, contains('recommended'));
      expect(top.discountCents, 500);
      expect(top.discountLabel, 'OLA TRANS client discount');
      expect(q.priced.last.isCarrier, isFalse);
    });

    test('an end travels as the saved address when there is one, else place and pin', () {
      const place = Place(id: 'p1', kind: 'street', name: 'Rue Joffre');
      expect(const PickedPlace(place: place, lat: 4.05, lng: 9.7).end.toJson(), {'place_id': 'p1', 'lat': 4.05, 'lng': 9.7});
      final a = Address.fromJson({'id': 'a1', 'label': 'Home', 'place': {'id': 'p1', 'kind': 'street', 'name': 'Rue Joffre'}})!;
      expect(PickedPlace.fromAddress(a).end.toJson(), {'address_id': 'a1'});
      expect(const QuoteEnd().isEmpty, isTrue);
    });

    test('an address reads street first, then the place', () {
      final a = Address.fromJson({
        'id': 'a1',
        'street_text': 'Rue Joffre',
        'place': {'id': 'p1', 'kind': 'quarter', 'name': 'Akwa', 'name_fr': 'Akwa'},
      })!;
      expect(a.line('en'), 'Rue Joffre, Akwa');
    });

    test('a place context drops its own name from the path', () {
      const p = Place(id: 'p', kind: 'quarter', name: 'Akwa', path: 'Akwa, Douala 1er, Douala');
      expect(p.contextLine(), 'Douala 1er, Douala');
      const q = Place(id: 'q', kind: 'quarter', name: 'Bonapriso', path: 'Bonapriso · Douala I · Douala');
      expect(q.contextLine(), 'Douala I, Douala');
    });

    test('a picked place survives the last-used round trip', () {
      const p = PickedPlace(place: Place(id: 'p1', kind: 'quarter', name: 'Akwa'), lat: 4.0, lng: 9.7, street: 'Rue X');
      final back = PickedPlace.fromJson(p.toJson())!;
      expect(back.place.id, 'p1');
      expect(back.street, 'Rue X');
      expect(back.end.toJson(), {'place_id': 'p1', 'lat': 4.0, 'lng': 9.7});
    });
  });
}
