import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_client.dart';
import 'auth_service.dart';

/// Map 0: the one shared map of places (doc 19), the caller's saved
/// addresses, and the answer-first delivery quote built on both.
///
/// Every place is a node in a tree (city → district → quarter → street or
/// landmark). The app never invents one: it searches, reverse-looks-up a pin,
/// or proposes a missing one for the desk to review.

double? _d(Object? v) => v is num ? v.toDouble() : double.tryParse('${v ?? ''}');
int? _i(Object? v) => v is num ? v.round() : int.tryParse('${v ?? ''}');
String? _s(Object? v) {
  final t = v?.toString().trim();
  return t == null || t.isEmpty ? null : t;
}

class Place {
  const Place({
    required this.id,
    required this.kind,
    required this.name,
    this.nameFr,
    this.lat,
    this.lng,
    this.path,
  });

  final String id;

  /// country, region, city, district, quarter, sub_quarter, street, landmark.
  final String kind;
  final String name;
  final String? nameFr;
  final double? lat;
  final double? lng;

  /// "Akwa, Douala 1er, Douala" when the server sent it.
  final String? path;

  String nameIn(String lang) => lang == 'fr' ? (nameFr ?? name) : name;

  /// The place under its parents, without repeating the name itself.
  String? contextLine() {
    final p = path;
    if (p == null || p.isEmpty) return null;
    // The search sends "Bonapriso · Douala I · Douala"; reverse builds commas.
    final parts = p.split(RegExp(r'[·,]')).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
    if (parts.isNotEmpty && parts.first.toLowerCase() == name.toLowerCase()) parts.removeAt(0);
    return parts.isEmpty ? null : parts.join(', ');
  }

  bool get hasPoint => lat != null && lng != null;

  static Place? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final id = _s(j['id']);
    final name = _s(j['name']);
    if (id == null || name == null) return null;
    return Place(
      id: id,
      kind: _s(j['kind']) ?? 'place',
      name: name,
      nameFr: _s(j['name_fr']),
      lat: _d(j['lat']),
      lng: _d(j['lng']),
      path: _s(j['path']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind,
    'name': name,
    if (nameFr != null) 'name_fr': nameFr,
    if (lat != null) 'lat': lat,
    if (lng != null) 'lng': lng,
    if (path != null) 'path': path,
  };
}

/// A saved address: the caller's own (Home, Work…) or the shop's pickup.
class Address {
  const Address({
    required this.id,
    this.label,
    this.place,
    this.placeId,
    this.street,
    this.details,
    this.lat,
    this.lng,
    this.contactName,
    this.phone,
    this.isDefault = false,
  });

  final String id;
  final String? label;
  final Place? place;
  final String? placeId;
  final String? street;
  final String? details;
  final double? lat;
  final double? lng;
  final String? contactName;
  final String? phone;
  final bool isDefault;

  /// "Rue Joffre, Akwa" — the street when there is one, then the place.
  String line(String lang) {
    final name = place?.nameIn(lang);
    return [street, name].whereType<String>().where((s) => s.isNotEmpty).join(', ');
  }

  static Address? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final id = _s(j['id']);
    if (id == null) return null;
    return Address(
      id: id,
      label: _s(j['label']),
      place: Place.fromJson(j['place']),
      placeId: _s(j['place_id']),
      street: _s(j['street_text']),
      details: _s(j['details']),
      lat: _d(j['lat']),
      lng: _d(j['lng']),
      contactName: _s(j['contact_name']),
      phone: _s(j['phone']),
      isDefault: j['is_default'] == true,
    );
  }
}

/// What the address picker hands back: a place, optionally a pin and a street,
/// and the saved address when it was saved (or picked from the book).
class PickedPlace {
  const PickedPlace({
    required this.place,
    this.lat,
    this.lng,
    this.street,
    this.details,
    this.address,
  });

  final Place place;
  final double? lat;
  final double? lng;
  final String? street;
  final String? details;
  final Address? address;

  factory PickedPlace.fromAddress(Address a) => PickedPlace(
    place: a.place ?? Place(id: a.placeId ?? '', kind: 'place', name: a.label ?? ''),
    lat: a.lat,
    lng: a.lng,
    street: a.street,
    details: a.details,
    address: a,
  );

  String line(String lang) {
    final a = address;
    if (a != null) return a.line(lang);
    return [street, place.nameIn(lang)].whereType<String>().where((s) => s.isNotEmpty).join(', ');
  }

  /// How this end travels to POST /shipping/quotes and the bookings.
  QuoteEnd get end => address != null
      ? QuoteEnd.address(address!.id)
      : QuoteEnd(placeId: place.id.isEmpty ? null : place.id, lat: lat, lng: lng);

  Map<String, dynamic> toJson() => {
    'place': place.toJson(),
    if (lat != null) 'lat': lat,
    if (lng != null) 'lng': lng,
    if (street != null) 'street': street,
    if (details != null) 'details': details,
  };

  static PickedPlace? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final place = Place.fromJson(j['place']);
    if (place == null) return null;
    return PickedPlace(
      place: place,
      lat: _d(j['lat']),
      lng: _d(j['lng']),
      street: _s(j['street']),
      details: _s(j['details']),
    );
  }
}

/// One end of a delivery as the quote API takes it.
class QuoteEnd {
  const QuoteEnd({this.addressId, this.placeId, this.lat, this.lng, this.text});
  const QuoteEnd.address(String id) : this(addressId: id);

  final String? addressId;
  final String? placeId;
  final double? lat;
  final double? lng;
  final String? text;

  bool get isEmpty => addressId == null && placeId == null && (lat == null || lng == null) && (text ?? '').isEmpty;

  Map<String, dynamic> toJson() => {
    if (addressId != null) 'address_id': addressId,
    if (placeId != null) 'place_id': placeId,
    if (lat != null && lng != null) ...{'lat': lat, 'lng': lng},
    if (text != null && text!.isNotEmpty) 'text': text,
  };

  String get key => jsonEncode(toJson());
}

/// The server's account of an end: what it understood the address to be.
class ResolvedEnd {
  const ResolvedEnd({this.place, this.addressId, this.label = '', this.source = 'none'});

  final Place? place;
  final String? addressId;
  final String label;

  /// address, place, pin, listing, store, text or none.
  final String source;

  bool get known => place != null || label.isNotEmpty;

  static ResolvedEnd fromJson(Object? raw) {
    if (raw is! Map) return const ResolvedEnd();
    final j = raw.cast<String, dynamic>();
    return ResolvedEnd(
      place: Place.fromJson(j['place']),
      addressId: _s(j['address_id']),
      label: _s(j['label']) ?? '',
      source: _s(j['source']) ?? 'none',
    );
  }
}

/// One way to send it: a carrier and a speed, priced, with its promise.
class QuoteOption {
  const QuoteOption({
    required this.key,
    required this.kind,
    this.carrierId,
    required this.carrierName,
    this.logoUrl,
    required this.isHouse,
    required this.serviceLevel,
    required this.serviceName,
    required this.quotable,
    this.reason,
    required this.priceCents,
    this.deliveryCents = 0,
    this.pickupCents = 0,
    this.codFeeCents = 0,
    this.discountCents = 0,
    this.etaMinMinutes,
    this.etaMaxMinutes,
    this.promiseBy,
    this.etaLabel,
    this.promiseLabel,
    this.badges = const [],
    this.discountLabel,
    this.availableRiders = 0,
  });

  final String key;

  /// `carrier` books through POST /carrier/book; `desk` through the request.
  final String kind;
  final String? carrierId;
  final String carrierName;
  final String? logoUrl;
  final bool isHouse;
  final String serviceLevel;
  final String serviceName;
  final bool quotable;
  final String? reason;
  final int priceCents;
  final int deliveryCents;
  final int pickupCents;
  final int codFeeCents;
  final int discountCents;
  final int? etaMinMinutes;
  final int? etaMaxMinutes;
  final DateTime? promiseBy;
  final String? etaLabel;

  /// "Today by 18:00", already in the caller's language.
  final String? promiseLabel;

  /// seller_courier, recommended, cheapest, fastest, discount.
  final List<String> badges;
  final String? discountLabel;
  final int availableRiders;

  bool get isCarrier => kind == 'carrier' && carrierId != null;

  static QuoteOption? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final key = _s(j['key']);
    if (key == null) return null;
    final b = (j['breakdown'] as Map?)?.cast<String, dynamic>() ?? const {};
    final disc = (j['discount'] as Map?)?.cast<String, dynamic>();
    return QuoteOption(
      key: key,
      kind: _s(j['kind']) ?? 'desk',
      carrierId: _s(j['carrier_id']),
      carrierName: _s(j['carrier_name']) ?? 'Mambanda Delivery',
      logoUrl: _s(j['logo_url']),
      isHouse: j['is_house'] == true,
      serviceLevel: _s(j['service_level']) ?? 'standard',
      serviceName: _s(j['service_name']) ?? _s(j['service_level']) ?? '',
      quotable: j['quotable'] == true,
      reason: _s(j['reason']),
      priceCents: _i(j['price_cents']) ?? 0,
      deliveryCents: _i(b['delivery_cents']) ?? 0,
      pickupCents: _i(b['pickup_cents']) ?? 0,
      codFeeCents: _i(b['cod_fee_cents']) ?? 0,
      discountCents: _i(b['discount_cents']) ?? 0,
      etaMinMinutes: _i(j['eta_min_minutes']),
      etaMaxMinutes: _i(j['eta_max_minutes']),
      promiseBy: DateTime.tryParse('${j['promise_by'] ?? ''}')?.toLocal(),
      etaLabel: _s(j['eta_label']),
      promiseLabel: _s(j['promise_label']),
      badges: [for (final b in (j['badges'] as List? ?? const [])) '$b'],
      discountLabel: _s(disc?['label']),
      availableRiders: _i(j['available_riders']) ?? 0,
    );
  }
}

/// From a listing: the item's price, how the shop lets it be paid, and the
/// way this quote priced (doc 20). `door` = the rider collects it; `direct` =
/// the buyer pays the shop.
class QuoteItem {
  const QuoteItem({this.priceCents, this.currency = 'XAF', this.ways = const ['direct'], this.way = 'direct', this.codAmountCents = 0});

  /// Null when the price is agreed with the seller (negotiable, on request).
  final int? priceCents;
  final String currency;
  final List<String> ways;
  final String way;
  final int codAmountCents;

  bool get atDoor => way == 'door' && codAmountCents > 0;
  bool get canChoose => ways.length > 1;

  static QuoteItem? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final j = raw.cast<String, dynamic>();
    final ways = [for (final w in (j['ways'] as List? ?? const [])) '$w'];
    return QuoteItem(
      priceCents: _i(j['price_cents']),
      currency: _s(j['currency']) ?? 'XAF',
      ways: ways.isEmpty ? const ['direct'] : ways,
      way: _s(j['way']) ?? 'direct',
      codAmountCents: _i(j['cod_amount_cents']) ?? 0,
    );
  }
}

/// The whole answer: where it understood both ends to be, and every option.
class DeliveryQuote {
  const DeliveryQuote({
    required this.from,
    required this.to,
    this.sizeKey,
    this.currency = 'XAF',
    this.options = const [],
    this.quotable = false,
    this.manualQuote = false,
    this.item,
  });

  final ResolvedEnd from;
  final ResolvedEnd to;
  final String? sizeKey;
  final String currency;
  final List<QuoteOption> options;
  final bool quotable;

  /// Nobody could price it: the desk quotes it in the chat.
  final bool manualQuote;

  /// Null when there is no listing (a package of the sender's own).
  final QuoteItem? item;

  List<QuoteOption> get priced => options.where((o) => o.quotable).toList(growable: false);

  static DeliveryQuote fromJson(Map<String, dynamic> j) => DeliveryQuote(
    from: ResolvedEnd.fromJson(j['from']),
    to: ResolvedEnd.fromJson(j['to']),
    sizeKey: _s(j['size_key']),
    currency: _s(j['currency']) ?? 'XAF',
    options: [
      for (final o in (j['options'] as List? ?? const [])) ?QuoteOption.fromJson(o),
    ],
    quotable: j['quotable'] == true,
    manualQuote: j['manual_quote'] == true,
    item: QuoteItem.fromJson(j['item']),
  );
}

/// Places, addresses and quotes. Search and reverse never throw (an empty
/// answer is an answer); writes and quotes do, so screens can say why.
class PlacesRepository {
  PlacesRepository._();
  static final PlacesRepository instance = PlacesRepository._();

  static const _lastToKey = 'ship_last_to_v1';

  Future<List<Place>> search(String q, {double? lat, double? lng, int limit = 12}) async {
    final query = q.trim();
    if (query.length < 2) return const [];
    try {
      final json = await ApiClient.instance.get('/places/search', query: {
        'q': query,
        'limit': '$limit',
        if (lat != null && lng != null) ...{'lat': '$lat', 'lng': '$lng'},
      }) as Map<String, dynamic>;
      return [for (final r in (json['results'] as List? ?? const [])) ?Place.fromJson(r)];
    } catch (e) {
      debugPrint('[places] search failed ($e)');
      return const [];
    }
  }

  /// The most specific place under a point, with its parents as the path.
  Future<Place?> reverse(double lat, double lng) async {
    try {
      final json = await ApiClient.instance.get('/places/reverse', query: {
        'lat': lat.toStringAsFixed(6),
        'lng': lng.toStringAsFixed(6),
      }) as Map<String, dynamic>;
      final place = Place.fromJson(json['place']);
      if (place == null) return null;
      final chain = [for (final r in (json['lineage'] as List? ?? const [])) ?Place.fromJson(r)];
      final path = chain
          .where((p) => const {'quarter', 'sub_quarter', 'district', 'city'}.contains(p.kind) || p.id == place.id)
          .map((p) => p.name)
          .join(', ');
      return Place(
        id: place.id,
        kind: place.kind,
        name: place.name,
        nameFr: place.nameFr,
        lat: place.lat,
        lng: place.lng,
        path: path.isEmpty ? null : path,
      );
    } catch (e) {
      debugPrint('[places] reverse failed ($e)');
      return null;
    }
  }

  /// "My street isn't listed": goes to the desk for review.
  Future<void> propose({required String name, String? parentId, double? lat, double? lng, String? kind}) async {
    await ApiClient.instance.post('/places/proposals', {
      'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (kind != null) 'kind': kind,
      if (lat != null && lng != null) ...{'lat': lat, 'lng': lng},
    });
  }

  // ── Addresses ────────────────────────────────────────────────────────────

  final ValueNotifier<List<Address>> addresses = ValueNotifier(const []);
  bool _loadedAddresses = false;

  Future<List<Address>> loadAddresses({bool force = false}) async {
    if (AuthService.instance.userId == null) return const [];
    if (_loadedAddresses && !force) return addresses.value;
    try {
      final json = await ApiClient.instance.get('/me/addresses') as Map<String, dynamic>;
      final list = (json['addresses'] ?? json['items']) as List? ?? const [];
      addresses.value = [for (final r in list) ?Address.fromJson(r)];
      _loadedAddresses = true;
    } catch (e) {
      debugPrint('[places] could not load addresses ($e)');
    }
    return addresses.value;
  }

  Address? get defaultAddress =>
      addresses.value.where((a) => a.isDefault).firstOrNull ?? addresses.value.firstOrNull;

  Map<String, dynamic> _addressBody(PickedPlace p, {String? label, String? contactName, String? phone, bool? isDefault}) => {
    'place_id': p.place.id,
    if (label != null && label.isNotEmpty) 'label': label,
    if (p.street != null && p.street!.isNotEmpty) 'street_text': p.street,
    if (p.details != null && p.details!.isNotEmpty) 'details': p.details,
    if (p.lat != null && p.lng != null) ...{'lat': p.lat, 'lng': p.lng},
    if (contactName != null && contactName.isNotEmpty) 'contact_name': contactName,
    if (phone != null && phone.isNotEmpty) 'phone': phone,
    if (isDefault != null) 'is_default': isDefault,
  };

  Future<Address?> saveAddress(PickedPlace p, {String? label, bool? isDefault}) async {
    final json = await ApiClient.instance.post('/me/addresses', _addressBody(p, label: label, isDefault: isDefault)) as Map<String, dynamic>;
    final a = Address.fromJson(json['address']);
    await loadAddresses(force: true);
    return a;
  }

  Future<Address?> updateAddress(String id, PickedPlace p, {String? label, bool? isDefault}) async {
    final json = await ApiClient.instance.patch('/me/addresses/$id', _addressBody(p, label: label, isDefault: isDefault)) as Map<String, dynamic>;
    final a = Address.fromJson(json['address']);
    await loadAddresses(force: true);
    return a;
  }

  Future<void> makeDefault(Address a) async {
    await ApiClient.instance.patch('/me/addresses/${a.id}', {'place_id': a.placeId ?? a.place?.id, 'is_default': true});
    await loadAddresses(force: true);
  }

  Future<void> deleteAddress(String id) async {
    await ApiClient.instance.delete('/me/addresses/$id');
    await loadAddresses(force: true);
  }

  // ── The shop's pickup address ────────────────────────────────────────────

  /// `hasStore` false means the caller has no shop to set one for.
  Future<({Address? address, bool hasStore})> storePickup() async {
    final json = await ApiClient.instance.get('/me/store/pickup-address') as Map<String, dynamic>;
    return (address: Address.fromJson(json['address']), hasStore: json['has_store'] != false);
  }

  Future<Address?> setStorePickup(PickedPlace p) async {
    final json = await ApiClient.instance.put('/me/store/pickup-address', _addressBody(p, label: 'Shop')) as Map<String, dynamic>;
    return Address.fromJson(json['address']);
  }

  // ── The last place they sent something ──────────────────────────────────

  Future<PickedPlace?> lastTo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('$_lastToKey:${AuthService.instance.userId ?? 'anon'}');
      return raw == null ? null : PickedPlace.fromJson(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  Future<void> rememberTo(PickedPlace p) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('$_lastToKey:${AuthService.instance.userId ?? 'anon'}', jsonEncode(p.toJson()));
    } catch (_) {}
  }

  // ── Quotes ───────────────────────────────────────────────────────────────

  /// Every carrier and speed for this delivery, priced, best first.
  /// From a product, `listingId` alone sets the origin and the size.
  Future<DeliveryQuote> quotes({
    String? listingId,
    QuoteEnd? from,
    required QuoteEnd to,
    String? sizeKey,
    String? lang,
    String? itemPayment,
  }) async {
    final json = await ApiClient.instance.post('/shipping/quotes', {
      'item_payment': ?itemPayment,
      if (listingId != null) 'listing_id': listingId,
      if (from != null && !from.isEmpty) 'from': from.toJson(),
      'to': to.toJson(),
      if (sizeKey != null && sizeKey.isNotEmpty && sizeKey != 'custom') 'size_key': sizeKey,
      if (lang != null) 'lang': lang,
    }) as Map<String, dynamic>;
    return DeliveryQuote.fromJson(json);
  }
}
