import 'dart:async';
import 'dart:convert';

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'api_client.dart';
import 'auth_service.dart';
import 'models.dart';
import 'places.dart' show QuoteEnd;
import 'shipping_model.dart';

/// Asking us to ship something.
///
/// The catalogue uses the same three layers as [BoardRepository] — whatever the
/// API last returned, then the device's copy, then nothing — because a list of
/// box sizes is exactly the kind of thing worth showing from yesterday. It is
/// fetched when the form opens rather than at launch: it is a few kilobytes
/// almost every session never needs, and the splash screen already waits on
/// enough.
///
/// Nothing here throws.
class ShippingRepository {
  ShippingRepository._();
  static final ShippingRepository instance = ShippingRepository._();

  static const _cacheKey = 'shipping_options_v1';

  final ValueNotifier<ShippingOptions> options = ValueNotifier(const ShippingOptions());

  bool _readCache = false;

  /// Whether the app should show any way in at all.
  bool get enabled => options.value.enabled;

  Future<void> loadOptions() async {
    if (!_readCache) {
      _readCache = true;
      await _readFromDisk();
    }
    try {
      final json = await ApiClient.instance.get('/shipping/options') as Map<String, dynamic>;
      options.value = ShippingOptions.fromJson(json);
      await _writeToDisk(json);
    } catch (e) {
      debugPrint('[shipping] could not refresh options, keeping what we had ($e)');
    }
  }

  /// Create a request. Returns the request and the conversation it opened, so
  /// the caller can go straight to the thread.
  Future<({ShippingRequest? request, Conversation? conversation})> create({
    required String source,
    String? listingId,
    String? itemTitle,
    String? productUrl,
    String? description,
    String? categorySlug,
    required String sizeKey,
    String? sizeCustom,
    int? budgetCents,
    required String fromLocation,
    required String toLocation,
    String? fromPlace,
    String? toPlace,
    String? tier,
    QuoteEnd? fromEnd,
    QuoteEnd? toEnd,
    String? serviceLevel,
    String? itemPayment,
    String? contactName,
    required String contactPhone,
    String? deliveryAddress,
    String? pickupAddress,
    String? pickupContactName,
    String? pickupPhone,
    String? note,
    List<String> photoPaths = const [],
    String locale = 'en',
  }) async {
    final json = await ApiClient.instance.post('/shipping-requests', {
      'source': source,
      if (listingId != null) 'listing_id': listingId,
      if (itemTitle != null && itemTitle.isNotEmpty) 'item_title': itemTitle,
      if (productUrl != null && productUrl.isNotEmpty) 'item_url': productUrl,
      if (description != null && description.isNotEmpty) 'item_description': description,
      if (categorySlug != null && categorySlug.isNotEmpty) 'category_slug': categorySlug,
      'size_key': sizeKey,
      if (sizeCustom != null && sizeCustom.isNotEmpty) 'size_custom': sizeCustom,
      if (budgetCents != null) 'budget_cents': budgetCents,
      'from_location': fromLocation,
      'to_location': toLocation,
      // The codes, so the server can price the route; the labels above stay
      // for the desk. Only the tier's code travels — never a price.
      if (fromPlace != null && fromPlace.isNotEmpty) 'from_place': fromPlace,
      if (toPlace != null && toPlace.isNotEmpty) 'to_place': toPlace,
      if (tier != null && tier.isNotEmpty) 'tier': tier,
      // Map 0 (1.0.52+): the ends as places or saved addresses, and the desk
      // speed picked from POST /shipping/quotes. The server re-prices it.
      if (fromEnd != null && !fromEnd.isEmpty) 'from_end': fromEnd.toJson(),
      if (toEnd != null && !toEnd.isEmpty) 'to_end': toEnd.toJson(),
      if (serviceLevel != null && serviceLevel.isNotEmpty) 'service_level': serviceLevel,
      'item_payment': ?itemPayment,
      if (contactName != null && contactName.isNotEmpty) 'contact_name': contactName,
      'contact_phone': contactPhone,
      if (deliveryAddress != null && deliveryAddress.isNotEmpty) 'delivery_address': deliveryAddress,
      if (pickupAddress != null && pickupAddress.isNotEmpty) 'pickup_address': pickupAddress,
      if (pickupContactName != null && pickupContactName.isNotEmpty)
        'pickup_contact_name': pickupContactName,
      if (pickupPhone != null && pickupPhone.isNotEmpty) 'pickup_phone': pickupPhone,
      if (note != null && note.isNotEmpty) 'note': note,
      if (photoPaths.isNotEmpty) 'photo_paths': photoPaths,
      'locale': locale,
    }) as Map<String, dynamic>;

    final conv = (json['conversation'] as Map?)?.cast<String, dynamic>();
    return (
      request: ShippingRequest.fromJson((json['request'] as Map?)?.cast<String, dynamic>()),
      // A request that was created but whose thread did not come back is still
      // a success: never lose a submitted request to a secondary failure.
      conversation: conv == null ? null : Conversation.fromJson(conv),
    );
  }

  /// What a route costs, per service tier — or that the catalogue cannot say.
  ///
  /// Throws on a network failure, unlike most of this class: the form shows a
  /// retry rather than silently offering the manual path for a bad connection.
  Future<ShippingQuote> quote({
    required String fromPlace,
    required String toPlace,
    required String sizeKey,
  }) async {
    final path = '/shipping/quote?from=${Uri.encodeQueryComponent(fromPlace)}'
        '&to=${Uri.encodeQueryComponent(toPlace)}'
        '&size=${Uri.encodeQueryComponent(sizeKey)}';
    final json = await ApiClient.instance.get(path) as Map<String, dynamic>;
    return ShippingQuote.fromJson(json);
  }

  /// Delivery companies that can take this route, priced from their own
  /// published rate cards (POST /carrier/quote). The house desk is left out:
  /// its tiers come from [quote]. Unquotable carriers are kept so the screen
  /// can say why; the list is already sorted best-first by the server.
  Future<List<CarrierOffer>> carrierQuote({
    required String fromPlace,
    required String toPlace,
    required String sizeKey,
  }) async {
    final json = await ApiClient.instance.post('/carrier/quote', {
      'from': fromPlace,
      'to': toPlace,
      'size_key': sizeKey,
    }) as Map<String, dynamic>;
    return (json['options'] as List? ?? const [])
        .whereType<Map>()
        .map((m) => CarrierOffer.fromJson(m.cast<String, dynamic>()))
        .where((o) => !o.isHouse && o.quotable)
        .toList();
  }

  /// Books the delivery with one company. The server re-prices it, creates
  /// the request (MB-xxxxx reference, thread, documents) and offers it to the
  /// company; nothing the client showed is trusted.
  Future<ShippingRequest?> bookCarrier({
    required String carrierId,
    String? listingId,
    required String itemTitle,
    String? itemDescription,
    required String sizeKey,
    String? fromPlace,
    String? toPlace,
    QuoteEnd? fromEnd,
    QuoteEnd? toEnd,
    String? serviceLevel,
    String? itemPayment,
    int? codAmountCents,
    String? pickupAddress,
    String? pickupContactName,
    String? pickupPhone,
    String? contactName,
    required String contactPhone,
    String? deliveryAddress,
    String? note,
    String locale = 'fr',
  }) async {
    String? opt(String? v) => v == null || v.trim().isEmpty ? null : v.trim();
    final json = await ApiClient.instance.post('/carrier/book', {
      'carrier_id': carrierId,
      if (listingId != null) 'listing_id': listingId,
      'item_title': itemTitle.length > 200 ? itemTitle.substring(0, 200) : itemTitle,
      if (opt(itemDescription) != null) 'item_description': opt(itemDescription),
      'size_key': sizeKey,
      if (opt(fromPlace) != null) 'from_place': opt(fromPlace),
      if (opt(toPlace) != null) 'to_place': opt(toPlace),
      if (fromEnd != null && !fromEnd.isEmpty) 'from_end': fromEnd.toJson(),
      if (toEnd != null && !toEnd.isEmpty) 'to_end': toEnd.toJson(),
      if (opt(serviceLevel) != null) 'service_level': opt(serviceLevel),
      'item_payment': ?itemPayment,
      if (codAmountCents != null && codAmountCents > 0) 'cod_amount_cents': codAmountCents,
      if (opt(pickupAddress) != null) 'pickup_address': opt(pickupAddress),
      if (opt(pickupContactName) != null) 'pickup_contact_name': opt(pickupContactName),
      if (opt(pickupPhone) != null) 'pickup_phone': opt(pickupPhone),
      if (opt(contactName) != null) 'contact_name': opt(contactName),
      'contact_phone': contactPhone.trim(),
      if (opt(deliveryAddress) != null) 'delivery_address': opt(deliveryAddress),
      if (opt(note) != null) 'note': opt(note),
      'locale': locale,
    }) as Map<String, dynamic>;
    return ShippingRequest.fromJson((json['request'] as Map?)?.cast<String, dynamic>());
  }

  /// Say yes to a price the desk set.
  Future<ShippingRequest?> accept(String id) async {
    final json = await ApiClient.instance.post('/shipping-requests/$id/accept') as Map<String, dynamic>;
    return ShippingRequest.fromJson((json['request'] as Map?)?.cast<String, dynamic>());
  }

  /// The confirmation, and the receipt once delivered. Reading makes a missing
  /// one exist, so this is safe to call the moment a request is created.
  Future<List<ShippingDocument>> documents(String id) async {
    final json = await ApiClient.instance.get('/shipping-requests/$id/documents') as Map<String, dynamic>;
    return (json['items'] as List? ?? const [])
        .whereType<Map>()
        .map((m) => ShippingDocument.fromJson(m.cast<String, dynamic>()))
        .whereType<ShippingDocument>()
        .toList(growable: false);
  }

  /// A document's own cache: keyed on its number, which does not rotate the
  /// way its signed URL does every ten minutes, and separate from the board
  /// media cache so a sweep there can never evict somebody's receipt.
  static final _docs = CacheManager(Config(
    'shipping_docs',
    stalePeriod: const Duration(days: 7),
    maxNrOfCacheObjects: 20,
  ));

  /// The PDF on disk, for sharing.
  Future<File> documentFile(ShippingDocument doc) =>
      _docs.getSingleFile(doc.url.toString(), key: 'shipdoc:${doc.number}');

  /// The caller's own shipments, newest first.
  final ValueNotifier<List<ShippingRequest>> shipments = ValueNotifier(const []);

  Future<void> refreshMine() async {
    try {
      final json = await ApiClient.instance.get('/shipping-requests') as Map<String, dynamic>;
      shipments.value = (json['items'] as List? ?? const [])
          .whereType<Map>()
          .map((m) => ShippingRequest.fromJson(m.cast<String, dynamic>()))
          .whereType<ShippingRequest>()
          .toList(growable: false);
    } catch (e) {
      debugPrint('[shipping] could not load shipments, keeping what we had ($e)');
    }
  }

  /// One shipment, with its whole journey.
  Future<ShippingRequest?> detail(String id) async {
    final json = await ApiClient.instance.get('/shipping-requests/$id') as Map<String, dynamic>;
    return ShippingRequest.fromJson(
      (json['request'] as Map?)?.cast<String, dynamic>(),
      tracking: json['tracking'] as List?,
    );
  }

  /// Follow the caller's shipments as they move.
  ///
  /// Subscribed to the request row rather than the checkpoint log, because a
  /// trigger touches the row on every checkpoint — so one row per shipment is
  /// enough to know something happened, and no location travels over the
  /// socket. The detail comes back over the authenticated call, where the read
  /// rules already are. Exactly the shape chat uses, for the same reasons.
  void startLive() {
    final uid = AuthService.instance.userId;
    if (uid == null || _live != null) return;
    _live = Supabase.instance.client
        .channel('shipping:$uid')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'shipping_requests',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: uid,
          ),
          callback: (_) => _onLiveChange(),
        )
        .subscribe();
  }

  Future<void> stopLive() async {
    final channel = _live;
    _live = null;
    _debounce?.cancel();
    if (channel != null) await Supabase.instance.client.removeChannel(channel);
  }

  RealtimeChannel? _live;
  Timer? _debounce;

  /// A single checkpoint writes several columns, which arrive as several
  /// events. Collapse them so the list is fetched once.
  void _onLiveChange() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      refreshMine();
      pulse.value++;
    });
  }

  /// Bumped whenever something moved, so an open detail screen can refetch.
  final ValueNotifier<int> pulse = ValueNotifier(0);

  Future<void> _readFromDisk() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw == null) return;
      final decoded = jsonDecode(raw);
      if (decoded is Map) options.value = ShippingOptions.fromJson(decoded.cast<String, dynamic>());
    } catch (_) {
      // A corrupt cache costs one fetch, not a broken form.
    }
  }

  Future<void> _writeToDisk(Map<String, dynamic> json) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey, jsonEncode(json));
    } catch (_) {
      // Storage unavailable — the value still applies for this session.
    }
  }
}

/// One delivery company's price for a route (from POST /carrier/quote).
class CarrierOffer {
  final String carrierId;
  final String name;
  final String? logoUrl;
  final bool isHouse;
  final bool quotable;
  final String? reason;
  final int priceCents;
  final int? etaMinH;
  final int? etaMaxH;
  final int availableRiders;
  final bool recommended;

  const CarrierOffer({
    required this.carrierId,
    required this.name,
    this.logoUrl,
    required this.isHouse,
    required this.quotable,
    this.reason,
    required this.priceCents,
    this.etaMinH,
    this.etaMaxH,
    required this.availableRiders,
    required this.recommended,
  });

  factory CarrierOffer.fromJson(Map<String, dynamic> j) {
    int? i(Object? v) => v is num ? v.round() : int.tryParse('${v ?? ''}');
    return CarrierOffer(
      carrierId: '${j['carrier_id']}',
      name: '${j['carrier_name'] ?? ''}',
      logoUrl: j['logo_url'] as String?,
      isHouse: j['is_house'] == true,
      quotable: j['quotable'] == true,
      reason: j['reason'] as String?,
      priceCents: i(j['price_cents']) ?? 0,
      etaMinH: i(j['eta_min_h']),
      etaMaxH: i(j['eta_max_h']),
      availableRiders: i(j['available_riders']) ?? 0,
      recommended: j['recommended'] == true,
    );
  }
}
