import 'api_client.dart';

/// Who is delivering what a chat is about, from `GET /conversations/:id/courier`.
///
/// Only ever the buyer's own request: the server answers `null` for the
/// seller, for threads with no live shipping request, and for older servers
/// (a 404 on the route), so the card simply does not appear.
class ChatCourier {
  final CourierRequest request;
  final CourierCompany? carrier;
  final CourierListing? listing;

  const ChatCourier({required this.request, this.carrier, this.listing});

  factory ChatCourier.fromJson(Map<String, dynamic> j) => ChatCourier(
    request: CourierRequest.fromJson(
      (j['request'] as Map).cast<String, dynamic>(),
    ),
    carrier: j['carrier'] is Map
        ? CourierCompany.fromJson((j['carrier'] as Map).cast<String, dynamic>())
        : null,
    listing: j['listing'] is Map
        ? CourierListing.fromJson((j['listing'] as Map).cast<String, dynamic>())
        : null,
  );
}

class CourierRequest {
  final String id;
  final String? reference;
  final String? itemTitle;
  final String status;
  final int? quotedTotalCents;
  final String currency;
  final int? etaDaysMin;
  final int? etaDaysMax;
  final DateTime? promiseBy;
  final DateTime? deliveredAt;
  final String? lastPlaceName;

  const CourierRequest({
    required this.id,
    required this.status,
    this.reference,
    this.itemTitle,
    this.quotedTotalCents,
    this.currency = 'XAF',
    this.etaDaysMin,
    this.etaDaysMax,
    this.promiseBy,
    this.deliveredAt,
    this.lastPlaceName,
  });

  factory CourierRequest.fromJson(Map<String, dynamic> j) => CourierRequest(
    id: j['id'].toString(),
    reference: j['reference']?.toString(),
    itemTitle: j['item_title']?.toString(),
    status: j['status']?.toString() ?? 'new',
    quotedTotalCents: (j['quoted_total_cents'] as num?)?.toInt(),
    currency: j['currency']?.toString() ?? 'XAF',
    etaDaysMin: (j['eta_days_min'] as num?)?.toInt(),
    etaDaysMax: (j['eta_days_max'] as num?)?.toInt(),
    promiseBy: DateTime.tryParse(j['promise_by']?.toString() ?? '')?.toLocal(),
    deliveredAt: DateTime.tryParse(
      j['delivered_at']?.toString() ?? '',
    )?.toLocal(),
    lastPlaceName: j['last_place_name']?.toString(),
  );
}

class CourierCompany {
  final String id;
  final String name;
  final String? logoUrl;
  final String? bannerUrl;
  final String? description;
  final String? city;
  final String? phone;
  final String? whatsapp;

  const CourierCompany({
    required this.id,
    required this.name,
    this.logoUrl,
    this.bannerUrl,
    this.description,
    this.city,
    this.phone,
    this.whatsapp,
  });

  factory CourierCompany.fromJson(Map<String, dynamic> j) => CourierCompany(
    id: j['id'].toString(),
    name: j['name']?.toString() ?? '',
    logoUrl: _blank(j['logo_url']),
    bannerUrl: _blank(j['banner_url']),
    description: _blank(j['description']),
    city: _blank(j['city']),
    phone: _blank(j['phone']),
    whatsapp: _blank(j['whatsapp']),
  );
}

class CourierListing {
  final String id;
  final String title;
  final List<String> imageUrls;

  const CourierListing({
    required this.id,
    required this.title,
    this.imageUrls = const [],
  });

  factory CourierListing.fromJson(Map<String, dynamic> j) => CourierListing(
    id: j['id'].toString(),
    title: j['title']?.toString() ?? '',
    imageUrls: ((j['image_urls'] as List?) ?? const [])
        .map((e) => e.toString())
        .toList(),
  );
}

String? _blank(Object? v) {
  final s = v?.toString().trim();
  return (s == null || s.isEmpty) ? null : s;
}

/// The courier for [conversationId], or null when there is none to show —
/// including when the request fails: the card is extra, never a reason to
/// put an error in the middle of a chat.
Future<ChatCourier?> fetchChatCourier(String conversationId) async {
  try {
    final json = await ApiClient.instance.get(
      '/conversations/$conversationId/courier',
    );
    final c = (json as Map?)?['courier'];
    return c is Map ? ChatCourier.fromJson(c.cast<String, dynamic>()) : null;
  } catch (_) {
    return null;
  }
}
