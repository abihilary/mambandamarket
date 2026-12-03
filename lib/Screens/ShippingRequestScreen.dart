import 'dart:async';

import 'package:flutter/material.dart';
import '../Components/brand_bag.dart';
import 'package:image_picker/image_picker.dart';

import '../Components/listing_picker.dart';
import '../Components/local_image.dart';
import '../api/api_client.dart';
import '../api/location_service.dart';
import '../api/models.dart';
import '../api/places.dart';
import '../Service/ChatRoomScreen.dart';
import 'ShipmentConfirmedScreen.dart';
import 'address/address_picker_screen.dart';
import '../api/auth_service.dart';
import '../api/repositories.dart';
import '../api/shipping_draft.dart';
import '../api/shipping_model.dart';
import '../api/shipping_repository.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import '../theme/breakpoints.dart';

/// "Ship this for me."
///
/// A pushed screen rather than a sheet: there are photos, a keyboard and two
/// nested modal pickers here, and a sheet holding a sheet is where that comes
/// apart.
///
/// Three steps (item, price, confirm) over one form and one draft. Every
/// field belongs to exactly one step (a test holds that), so "may I continue"
/// is [ShippingDraft.missingIn] and nothing else.
///
/// From a product it opens on the answer (Map 0, doc 19): the seller's pickup
/// address is the From, the item and size come from the listing, the To is the
/// buyer's default address (else the last one used, else where the phone is),
/// and every carrier and speed is priced in one list straight away. Only a
/// buyer with none of those is asked anything, and then it is the address
/// picker. The generic "send a package" entry starts on the item and picks
/// both ends with the same picker.
class ShippingRequestScreen extends StatefulWidget {
  const ShippingRequestScreen({
    super.key,
    this.initialListing,
    this.initialSource,
    this.initialFromCity,
  });

  /// Pre-picked product, for arriving from somewhere that already has one.
  final Listing? initialListing;

  /// Where the goods already are, for arriving from somewhere that knows the
  /// seller but has no listing to read a city off — a chat thread about
  /// nothing in particular. Ignored when [initialListing] carries its own.
  final String? initialFromCity;

  /// Which path to open on, for arriving from a screen where the choice was
  /// already made — "deliver my purchase" is a Mambanda listing, the other two
  /// are something from outside. Null shows the chooser as before.
  final ShippingSource? initialSource;

  @override
  State<ShippingRequestScreen> createState() => _ShippingRequestScreenState();
}

class _ShippingRequestScreenState extends State<ShippingRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scroll = ScrollController();
  final _picker = ImagePicker();

  final _url = TextEditingController();
  final _description = TextEditingController();
  final _sizeCustom = TextEditingController();
  final _budget = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _note = TextEditingController();
  final _pickupAddress = TextEditingController();
  final _pickupName = TextEditingController();
  final _pickupPhone = TextEditingController();

  // One key per field the form can scroll to, in the order they appear.
  final _keys = <ShippingField, GlobalKey>{
    for (final f in ShippingField.values) f: GlobalKey(),
  };

  ShippingSource? _source;
  Listing? _listing;
  String? _categorySlug;
  String _sizeCode = '';
  final List<XFile> _photos = [];

  List<Category> _categories = const [];
  bool _submitting = false;

  /// Where it starts. Null on a product means "the seller's shop": the server
  /// resolves the pickup address from the listing, so the app never guesses.
  PickedPlace? _from;
  PickedPlace? _to;

  /// Still working out the To on open (saved address, last used, location).
  bool _seeding = true;

  ShippingStep _step = ShippingStep.values.first;

  /// The step the screen opened on: back from here leaves the screen.
  ShippingStep _entry = ShippingStep.values.first;

  /// How far they have been, so the header lets them tap back but not skip.
  ShippingStep _furthest = ShippingStep.values.first;

  DeliveryQuote? _quote;
  bool _quoteLoading = false;
  bool _quoteFailed = false;

  /// What the current quote answers, so re-entering the step with nothing
  /// changed does not ask again.
  String? _quoteKey;

  /// The chosen option's key (`desk:standard`, `<carrier>:<level>`…).
  String? _optionKey;

  /// How the buyer chose to pay for the item (`door`, `direct`); null until
  /// they choose, so the server's default for this shop applies (doc 20).
  String? _itemWayChoice;

  @override
  void initState() {
    super.initState();
    if (widget.initialListing != null) _takeListing(widget.initialListing!);
    if (widget.initialSource != null && _source == null) _source = widget.initialSource;

    final profile = AuthService.instance.me.value?.profile;
    _name.text = profile?.displayName ?? '';
    _phone.text = profile?.phone ?? '';

    if (_listing != null) {
      _step = _entry = _furthest = ShippingStep.quote;
    }
    _load();
  }

  @override
  void dispose() {
    _scroll.dispose();
    for (final c in [
      _url,
      _description,
      _sizeCustom,
      _budget,
      _name,
      _phone,
      _address,
      _note,
      _pickupAddress,
      _pickupName,
      _pickupPhone,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String get _lang => Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';

  Future<void> _load() async {
    await Future.wait([
      ShippingRepository.instance.loadOptions(),
      ListingsRepository.instance.categories().then((cats) {
        if (mounted) setState(() => _categories = cats);
      }).catchError((Object _) {
        // The category picker is the only thing that needs these, and it has
        // its own empty state.
      }),
      _seedEnds(),
    ]);
    if (!mounted) return;
    setState(() => _seeding = false);
    if (_step == ShippingStep.quote) {
      if (_to == null) {
        // Nothing to go on: the answer needs one question, so ask it.
        WidgetsBinding.instance.addPostFrameCallback((_) => _pickTo());
      } else {
        _fetchQuote();
      }
    }
  }

  /// The ends we can fill without asking.
  Future<void> _seedEnds() async {
    final city = (widget.initialFromCity ?? '').trim();
    if (_listing == null && _from == null && city.isNotEmpty) {
      final hits = await PlacesRepository.instance.search(city.split(',').first, limit: 5);
      final hit = hits.where((p) => p.kind == 'city' || p.kind == 'quarter' || p.kind == 'district').firstOrNull ?? hits.firstOrNull;
      if (hit != null && _from == null) _from = PickedPlace(place: hit, lat: hit.lat, lng: hit.lng);
    }

    if (_to != null) return;
    PickedPlace? to;
    if (AuthService.instance.userId != null) {
      await PlacesRepository.instance.loadAddresses();
      final d = PlacesRepository.instance.defaultAddress;
      if (d != null && (d.place != null || d.placeId != null)) to = PickedPlace.fromAddress(d);
    }
    to ??= await PlacesRepository.instance.lastTo();
    if (to == null) {
      // Only a position we already have: asking for permission is for when
      // somebody presses "Use my location", not for opening a screen.
      final c = LocationService.instance.cached;
      if (c != null) {
        final p = await PlacesRepository.instance.reverse(c.lat, c.lng);
        if (p != null) to = PickedPlace(place: p, lat: c.lat, lng: c.lng);
      }
    }
    if (to != null && _to == null && mounted) _takeTo(to);
  }

  ShippingOptions get _options => ShippingRepository.instance.options.value;

  /// The sizes for the chosen category, resolved leaf → parent → default.
  List<ShippingSize> get _sizes {
    final slug = _categorySlug;
    final parent = slug == null
        ? null
        : _categories.where((c) => c.slug == slug).firstOrNull?.parentSlug;
    return _options.sizesFor(slug, parentSlug: parent);
  }

  ShippingDraft get _draft => ShippingDraft(
    source: _source,
    listing: _listing,
    productUrl: _url.text,
    description: _description.text,
    categorySlug: _categorySlug ?? '',
    sizeCode: _sizeCode,
    sizeCustom: _sizeCustom.text,
    categoryHasPresets: _sizes.isNotEmpty,
    fromLocation: _fromLocation,
    toLocation: _toLocation,
    contactPhone: _phone.text,
  );

  /// What the desk reads: the seller's shop as the server resolved it, or the
  /// place they picked.
  String get _fromLocation {
    final from = _from;
    if (from != null) return from.line(_lang);
    if (_listing == null) return '';
    final resolved = _quote?.from.label ?? '';
    if (resolved.isNotEmpty) return resolved;
    final city = (_listing!.city ?? '').trim();
    return city.isNotEmpty ? city : 'Seller';
  }

  String get _toLocation => _to?.line(_lang) ?? '';

  void _takeListing(Listing listing) {
    _listing = listing;
    _source = ShippingSource.mambanda;
    // The seller's shop is the From now; an earlier pick no longer applies.
    _from = null;
    // The listing already answers these; leave them editable but filled.
    if ((_categorySlug ?? '').isEmpty && listing.categorySlug.isNotEmpty) {
      _categorySlug = listing.categorySlug;
    }
  }

  void _takeTo(PickedPlace to) {
    _to = to;
    // Prefill what the rider needs from the address; never overwrite typing.
    final directions = [to.street, to.details].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    if (_address.text.trim().isEmpty && directions.isNotEmpty) _address.text = directions;
    final a = to.address;
    if (a != null) {
      if ((a.contactName ?? '').isNotEmpty && _name.text.trim().isEmpty) _name.text = a.contactName!;
      if ((a.phone ?? '').isNotEmpty && _phone.text.trim().isEmpty) _phone.text = a.phone!;
    }
  }

  Future<void> _pickTo() async {
    if (!mounted) return;
    final picked = await pickAddress(
      context,
      title: context.l10n.addrPickToTitle,
      initial: _to?.address == null ? _to : null,
    );
    if (picked == null || !mounted) return;
    setState(() => _takeTo(picked));
    unawaited(PlacesRepository.instance.rememberTo(picked));
    if (_step == ShippingStep.quote) _fetchQuote();
  }

  Future<void> _pickFrom() async {
    final picked = await pickAddress(
      context,
      title: context.l10n.addrPickFromTitle,
      initial: _from?.address == null ? _from : null,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _from = picked;
      final directions = [picked.street, picked.details].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
      if (_pickupAddress.text.trim().isEmpty && directions.isNotEmpty) _pickupAddress.text = directions;
    });
    if (_step == ShippingStep.quote) _fetchQuote();
  }

  Future<void> _pickListing() async {
    final chosen = await showListingPicker(context);
    if (chosen == null || !mounted) return;
    setState(() {
      _sizeCode = '';
      _takeListing(chosen);
    });
  }

  Future<void> _addPhotos() async {
    if (_photos.length >= 6) {
      _toast(context.l10n.shipPhotoLimit);
      return;
    }
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.l10n.createTakePhotoWithCamera),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.l10n.createChooseFromGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    if (source == ImageSource.camera) {
      final shot = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (shot != null && mounted) setState(() => _photos.add(shot));
      return;
    }
    final picked = await _picker.pickMultiImage(
      imageQuality: 85,
      maxWidth: 1200,
    );
    if (picked.isEmpty || !mounted) return;
    setState(() => _photos.addAll(picked.take(6 - _photos.length)));
  }

  void _toast(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.danger : null,
      ),
    );
  }

  /// Scroll to the first thing still missing, rather than naming it in a
  /// snackbar and leaving them to hunt for it.
  void _revealFirstMissing() {
    final first = _draft.missingIn(_step).firstOrNull;
    if (first == ShippingField.to) {
      _pickTo();
      return;
    }
    if (first == ShippingField.from && _listing == null) {
      _pickFrom();
      return;
    }
    if (first == null) return;
    final ctx = _keys[first]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      alignment: 0.2,
      duration: const Duration(milliseconds: 300),
    );
  }

  // ── Steps ──────────────────────────────────────────────────────────────────

  void _goTo(ShippingStep step) {
    setState(() {
      _step = step;
      if (step.index > _furthest.index) _furthest = step;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
    if (step == ShippingStep.quote) _fetchQuote();
  }

  void _next() {
    _formKey.currentState?.validate();
    final missing = _draft.missingIn(_step);
    if (missing.isNotEmpty) {
      if (!(missing.first == ShippingField.to || missing.first == ShippingField.from)) {
        _toast(context.l10n.shipFixFields, error: true);
      }
      _revealFirstMissing();
      return;
    }
    if (_step == ShippingStep.confirm) {
      _submit();
      return;
    }
    _goTo(ShippingStep.values[_step.index + 1]);
  }

  void _back() {
    if (_step.index <= _entry.index) {
      Navigator.maybePop(context);
      return;
    }
    _goTo(ShippingStep.values[_step.index - 1]);
  }

  /// The size the request carries: theirs, else the one the quote assumed.
  String get _effectiveSize {
    if (_sizeCode.isNotEmpty) return _sizeCode;
    return _quote?.sizeKey ?? ShippingDraft.customSize;
  }

  Future<void> _fetchQuote({bool force = false}) async {
    final to = _to;
    if (to == null || (_listing == null && _from == null)) {
      setState(() {
        _quote = null;
        _quoteKey = null;
        _quoteFailed = false;
      });
      return;
    }
    String keyFor(String size) => '${_listing?.id}|${_from?.end.key}|${to.end.key}|$size|$_itemWayChoice';
    if (!force && keyFor(_sizeCode) == _quoteKey && _quote != null) return;
    setState(() {
      _quoteLoading = true;
      _quoteFailed = false;
    });
    try {
      final q = await PlacesRepository.instance.quotes(
        listingId: _listing?.id,
        from: _from?.end,
        to: to.end,
        sizeKey: _sizeCode,
        lang: _lang,
        itemPayment: _itemWayChoice,
      );
      if (!mounted || _to != to) return;
      setState(() {
        _quote = q;
        _quoteLoading = false;
        // The size the server defaulted from the category becomes theirs,
        // still changeable on the item step.
        if (_sizeCode.isEmpty && q.sizeKey != null && _options.sizes.containsKey(q.sizeKey)) {
          _sizeCode = q.sizeKey!;
        }
        _quoteKey = keyFor(_sizeCode);
        final priced = q.priced;
        if (!priced.any((o) => o.key == _optionKey)) {
          _optionKey = (priced.where((o) => o.badges.contains('recommended')).firstOrNull ?? priced.firstOrNull)?.key;
        }
      });
    } catch (e) {
      debugPrint('[shipping] quotes failed ($e)');
      if (!mounted) return;
      setState(() {
        _quoteLoading = false;
        _quoteFailed = true;
        _quote = null;
        _quoteKey = null;
      });
    }
  }

  QuoteOption? get _selected =>
      _quote?.priced.where((o) => o.key == _optionKey).firstOrNull;

  /// A price is on the table and one option is chosen.
  bool get _isQuoted => _selected != null;

  /// The listing's price when it is firm; null when it is agreed in the chat
  /// (negotiable, on request) or there is no listing.
  int? get _itemCents {
    final l = _listing;
    if (l == null || l.hasNoAmount || l.priceMode == 'negotiable' || l.priceCents <= 0) return null;
    return l.priceCents;
  }

  /// The item as the server priced it. Null before the server knows doc 20,
  /// in which case the listing's own price stands in.
  QuoteItem? get _item => _quote?.item;

  /// `door`: the rider collects the item; `direct`: the buyer pays the shop.
  String get _itemWay => _item?.way ?? (_itemCents != null ? 'door' : 'direct');

  int? get _itemPriceCents => _item?.priceCents ?? _itemCents;

  /// The one number the buyer hands the rider: item + delivery at the door,
  /// or the delivery alone when the item is paid to the shop.
  int? get _doorTotalCents {
    final chosen = _selected;
    if (chosen == null || _listing == null) return null;
    if (_itemWay == 'direct') return chosen.priceCents;
    final item = _itemPriceCents;
    return item == null ? null : item + chosen.priceCents;
  }

  /// The cash fee on the door way: known when this quote priced the door.
  int _cashFeeFor(QuoteOption o) => _itemWay == 'door' ? o.codFeeCents : 0;

  void _chooseItemWay(String way) {
    if (way == _itemWay) return;
    setState(() => _itemWayChoice = way);
    // The cash fee depends on it, so ask again.
    _fetchQuote(force: true);
  }

  Widget _payBox(QuoteOption? chosen, String currency) => _PayBox(
    itemCents: _itemPriceCents,
    way: _itemWay,
    deliveryCents: chosen == null ? null : chosen.priceCents - (_itemWay == 'door' ? chosen.codFeeCents : 0),
    cashFeeCents: chosen != null && _itemWay == 'door' ? chosen.codFeeCents : 0,
    currency: currency,
  );

  String get _itemTitle {
    final l10n = context.l10n;
    final t = _listing?.title ??
        (_description.text.trim().isNotEmpty ? _description.text.trim() : _url.text.trim());
    return t.isEmpty ? l10n.shipSummaryItem : t;
  }

  Future<void> _submit() async {
    if (_submitting) return;
    _formKey.currentState?.validate();
    if (!_draft.isReady) {
      _toast(context.l10n.shipFixFields, error: true);
      _revealFirstMissing();
      return;
    }

    setState(() => _submitting = true);
    final l10n = context.l10n;
    final locale = _lang;
    final to = _to;

    try {
      final paths = <String>[];
      for (final photo in _photos) {
        paths.add(await ListingsRepository.instance.uploadChatFile(photo));
      }

      final chosen = _selected;
      if (chosen != null && chosen.isCarrier) {
        final title = _itemTitle;
        final request = await ShippingRepository.instance.bookCarrier(
          carrierId: chosen.carrierId!,
          listingId: _listing?.id,
          itemTitle: title,
          itemDescription: _description.text.trim(),
          sizeKey: _effectiveSize,
          fromEnd: _from?.end,
          toEnd: to?.end,
          serviceLevel: chosen.serviceLevel,
          itemPayment: _item?.way,
          pickupAddress: _pickupAddress.text,
          pickupContactName: _pickupName.text,
          pickupPhone: _pickupPhone.text,
          contactName: _name.text,
          contactPhone: _phone.text,
          deliveryAddress: _address.text,
          note: _note.text,
          locale: locale,
        );
        if (to != null) unawaited(PlacesRepository.instance.rememberTo(to));
        if (!mounted) return;
        await ChatRepository.instance.refresh();
        unawaited(ShippingRepository.instance.refreshMine());
        if (!mounted) return;
        _toast(l10n.shipCarrierBooked(chosen.carrierName));
        if (request != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => ShipmentConfirmedScreen(request: request, conversation: null)),
          );
        } else {
          Navigator.pop(context);
        }
        return;
      }

      final budget = _budget.text.trim();
      final size = _effectiveSize;
      final result = await ShippingRepository.instance.create(
        source: _source == ShippingSource.mambanda ? 'mambanda' : 'external',
        listingId: _listing?.id,
        itemTitle: _listing?.title,
        productUrl: _url.text.trim(),
        description: _description.text.trim(),
        categorySlug: _categorySlug,
        sizeKey: size,
        sizeCustom: size == ShippingDraft.customSize
            ? (_sizeCustom.text.trim().isEmpty
                  ? l10n.shipSizeNoPresets
                  : _sizeCustom.text.trim())
            : null,
        budgetCents: budget.isEmpty || chosen != null
            ? null
            : toMinorUnits(num.tryParse(budget) ?? 0, currency: 'XAF'),
        fromLocation: _fromLocation,
        toLocation: _toLocation,
        fromEnd: _from?.end,
        toEnd: to?.end,
        serviceLevel: chosen?.serviceLevel,
        itemPayment: _item?.way,
        contactName: _name.text.trim(),
        contactPhone: _phone.text.trim(),
        deliveryAddress: _address.text.trim(),
        pickupAddress: _pickupAddress.text.trim(),
        pickupContactName: _pickupName.text.trim(),
        pickupPhone: _pickupPhone.text.trim(),
        note: _note.text.trim(),
        photoPaths: paths,
        locale: locale,
      );
      if (to != null) unawaited(PlacesRepository.instance.rememberTo(to));

      if (!mounted) return;
      // The thread exists now; make sure the inbox knows before they can tap
      // into it. The shipments list refreshes on its own — no need to wait.
      await ChatRepository.instance.refresh();
      unawaited(ShippingRepository.instance.refreshMine());
      if (!mounted) return;
      final request = result.request;
      final thread = result.conversation;
      if (request != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                ShipmentConfirmedScreen(request: request, conversation: thread),
          ),
        );
      } else if (thread != null) {
        // The request came back without its row: the thread still exists,
        // and landing in it is better than a dead end.
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ChatRoomScreen(conversation: thread),
          ),
        );
        _toast(l10n.shipCreated);
      } else {
        Navigator.pop(context);
        _toast(l10n.shipCreated);
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast(switch (e.code) {
        'shipping_unavailable' => l10n.shipUnavailable,
        'rate_limited' => l10n.shipTooMany,
        'listing_unavailable' => l10n.shipListingGone,
        'not_quotable' => l10n.shipCarrierUnavailable,
        _ => e.message,
      }, error: true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast(l10n.shipFailed, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final showsBar = !(_step == ShippingStep.item && _source == null);
    return PopScope(
      canPop: _step.index <= _entry.index,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.shipTitle,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: ContentFrame(
        maxWidth: Breakpoints.form,
        child: Form(
          key: _formKey,
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              _StepHeader(current: _step, furthest: _furthest, onTap: _goTo),
              const SizedBox(height: 18),
              ..._stepBody(),
            ],
          ),
        ),
      ),
        bottomNavigationBar: !showsBar
            ? null
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      if (_step.index > _entry.index) ...[
                        OutlinedButton(
                          onPressed: _submitting ? null : _back,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 52),
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: Text(l10n.shipBack),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: ElevatedButton(
                          key: const Key('ship-next'),
                          onPressed: _submitting || (_step == ShippingStep.quote && _quoteLoading) ? null : _next,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: _submitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  _step != ShippingStep.confirm
                                      ? l10n.shipContinue
                                      : _doorTotalCents != null
                                      ? l10n.shipConfirmPayDoor(
                                          formatPrice(_doorTotalCents!, currency: _quote?.currency ?? 'XAF'),
                                        )
                                      : _isQuoted
                                      ? l10n.shipConfirmRequest
                                      : l10n.shipSubmit,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  String _sizeLabel() {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final size = _options.sizes[_effectiveSize];
    if (_effectiveSize == ShippingDraft.customSize || size == null) {
      return _sizeCustom.text.trim().isEmpty ? l10n.shipSizeOther : _sizeCustom.text.trim();
    }
    return size.labelFor(locale);
  }

  List<Widget> _stepBody() {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    switch (_step) {
      case ShippingStep.item:
        return [
          _chooser(),
          if (_source != null) ...[
            const SizedBox(height: 8),
            ..._itemSection(),
            const SizedBox(height: 14),
            // The link above is optional — it can be absolutely anything, and
            // most of it has no link. A description is the normal answer, so
            // the "one or the other" message lives here.
            TextFormField(
              key: _source == ShippingSource.external
                  ? _keys[ShippingField.item]
                  : null,
              controller: _description,
              maxLines: 4,
              maxLength: 2000,
              onChanged: (_) => setState(() {}),
              decoration: _field(
                l10n.shipDescriptionLabel,
                hint: l10n.shipDescriptionHint,
              ),
              validator: (_) =>
                  _source == ShippingSource.external &&
                      _draft.missing.contains(ShippingField.item)
                  ? l10n.shipItemRequired
                  : null,
            ),
            ..._sizeSection(),
          ],
        ];

      case ShippingStep.quote:
        final q = _quote;
        final priced = q?.priced ?? const <QuoteOption>[];
        return [
          _routeCard(),
          if (_listing != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.shipItemLine(_listing!.title, _sizeLabel()),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
                  ),
                ),
                TextButton(
                  onPressed: () => _goTo(ShippingStep.item),
                  child: Text(l10n.shipEditItem),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          if (_seeding || _quoteLoading) ...[
            const SizedBox(height: 28),
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 16),
            Center(
              child: Text(
                l10n.shipQuoteLoading,
                style: TextStyle(color: scheme.onSurfaceVariant),
              ),
            ),
          ] else if (_to == null || (_listing == null && _from == null)) ...[
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('ship-choose-to'),
              onPressed: _from == null && _listing == null ? _pickFrom : _pickTo,
              icon: const Icon(Icons.search),
              label: Text(_from == null && _listing == null ? l10n.shipChooseFrom : l10n.shipChooseTo),
              style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            ),
          ] else if (_quoteFailed) ...[
            Text(
              l10n.shipQuoteFailed,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _fetchQuote(force: true),
              icon: const Icon(Icons.refresh),
              label: Text(l10n.shipRetry),
            ),
            const SizedBox(height: 20),
            const _ManualQuoteCard(),
          ] else if (priced.isEmpty) ...[
            const _ManualQuoteCard(),
            if (_listing != null) ...[
              const SizedBox(height: 14),
              _payBox(null, _listing!.currency),
            ],
          ] else ...[
            Text(
              l10n.shipOptionsTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.shipOptionsIntro,
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            for (final o in priced) ...[
              _OptionCard(
                option: o,
                currency: q!.currency,
                selected: o.key == _optionKey,
                onTap: () => setState(() => _optionKey = o.key),
              ),
              const SizedBox(height: 10),
            ],
            // From a product, the trip is only half of it: say what the item
            // costs and that both are paid together, at the door.
            if (_listing != null) ...[
              const SizedBox(height: 4),
              _payBox(_selected, q!.currency),
            ],
          ],
        ];

      case ShippingStep.confirm:
        final chosen = _selected;
        final currency = _quote?.currency ?? 'XAF';
        final pickup = [
          const SizedBox(height: 24),
          _SectionTitle(l10n.shipSenderTitle),
          const SizedBox(height: 10),
          ..._pickupContactFields(),
        ];
        return [
          _SummaryCard(
            rows: [
              (l10n.shipSummaryItem, _itemTitle),
              (
                l10n.shipSummaryRoute,
                l10n.shipRoute(_fromLocation, _toLocation),
              ),
              (l10n.shipSummarySize, _sizeLabel()),
              if (chosen != null)
                (
                  l10n.shipSummaryCarrier,
                  [
                    chosen.carrierName,
                    if (chosen.serviceName.isNotEmpty) chosen.serviceName,
                    ?(chosen.promiseLabel ?? chosen.etaLabel),
                  ].join(' · '),
                ),
            ],
            price: chosen == null ? null : formatPrice(chosen.priceCents, currency: currency),
            priceLabel: _listing != null ? l10n.shipPayDelivery : null,
          ),
          if (_listing != null) ...[
            const SizedBox(height: 12),
            if (_item?.canChoose == true && chosen != null) ...[
              _ItemWayPicker(
                way: _itemWay,
                doorTotal: _itemPriceCents == null ? null : formatPrice(_itemPriceCents! + chosen.priceCents - chosen.codFeeCents + _cashFeeFor(chosen), currency: currency),
                directTotal: formatPrice(chosen.priceCents - (_itemWay == 'door' ? chosen.codFeeCents : 0), currency: currency),
                onChanged: _quoteLoading ? null : _chooseItemWay,
              ),
              const SizedBox(height: 12),
            ],
            _payBox(chosen, currency),
            const SizedBox(height: 12),
            _WhenBox(
              doorLine: _doorTotalCents == null
                  ? l10n.shipWhenDoorAgreed
                  : _itemWay == 'direct'
                  ? l10n.shipWhenDoorDeliveryOnly(formatPrice(_doorTotalCents!, currency: currency))
                  : l10n.shipWhenDoor(formatPrice(_doorTotalCents!, currency: currency)),
            ),
          ],
          // From a product the seller's shop is the pickup; their details are
          // for the rare case the buyer knows better, so they wait folded.
          if (_listing != null)
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: _SectionTitle(l10n.shipSellerContactTitle),
                children: [..._pickupContactFields(), const SizedBox(height: 8)],
              ),
            )
          else
            ...pickup,
          const SizedBox(height: 24),
          _SectionTitle(l10n.shipReceiverTitle),
          const SizedBox(height: 10),
          ..._deliveryContactFields(),
          const SizedBox(height: 24),
          _SectionTitle(l10n.shipDetailsTitle),
          const SizedBox(height: 10),
          TextFormField(
            controller: _note,
            maxLines: 3,
            decoration: _field(l10n.shipNoteLabel),
          ),
          // A budget beside a firm price is a contradiction; it only means
          // something when the desk is going to name the price.
          if (chosen == null) ...[
            const SizedBox(height: 12),
            TextFormField(
              controller: _budget,
              keyboardType: TextInputType.number,
              decoration: _field(
                l10n.shipBudgetLabel,
                hint: l10n.shipBudgetHint,
              ),
            ),
          ],
        ];
    }
  }

  /// From and To, as one card: tap an end to change it. A product's From is
  /// the seller's shop and is not theirs to move.
  Widget _routeCard() {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final listing = _listing;
    final shopPlace = _quote?.from.label ?? '';
    final fromText = listing != null
        ? (shopPlace.isNotEmpty ? l10n.shipFromShop(shopPlace) : l10n.shipFromSeller)
        : (_from?.line(_lang) ?? l10n.shipChooseFrom);
    final toText = _to?.line(_lang) ?? l10n.shipChooseTo;
    Widget end({
      required Key key,
      required IconData icon,
      required String label,
      required String text,
      required bool set,
      VoidCallback? onTap,
    }) =>
        InkWell(
          key: key,
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
            child: Row(
              children: [
                Icon(icon, color: tokens.accentInk),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
                      Text(
                        text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: set ? null : tokens.accentInk,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onTap != null) Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
        );
    return Container(
      key: _keys[ShippingField.from],
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          end(
            key: const Key('ship-from'),
            icon: listing != null ? Icons.storefront_outlined : Icons.trip_origin,
            label: l10n.shipFromLabel,
            text: fromText,
            set: listing != null || _from != null,
            onTap: listing != null ? null : _pickFrom,
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          end(
            key: const Key('ship-to'),
            icon: Icons.location_on_outlined,
            label: l10n.shipToLabel,
            text: toText,
            set: _to != null,
            onTap: _pickTo,
          ),
        ],
      ),
    );
  }

  // ── The one decision the rest of the form hangs off ─────────────────────────

  Widget _chooser() {
    final l10n = context.l10n;
    if (_source == null) {
      return Column(
        key: _keys[ShippingField.source],
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.shipPathQuestion,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _PathCard(
            mark: const BrandBag(size: 28),
            title: l10n.shipPathMarketTitle,
            body: l10n.shipPathMarketBody,
            // Choosing the path and choosing the product are one gesture.
            onTap: _pickListing,
          ),
          const SizedBox(height: 10),
          _PathCard(
            icon: Icons.link_rounded,
            title: l10n.shipPathOtherTitle,
            body: l10n.shipPathOtherBody,
            onTap: () => setState(() => _source = ShippingSource.external),
          ),
        ],
      );
    }

    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _itemLeading(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _listing?.title ??
                      (_source == ShippingSource.mambanda
                          ? l10n.shipPathMarketTitle
                          : l10n.shipPathOtherTitle),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (_listing != null)
                  Text(
                    _listing!.displayPrice,
                    style: TextStyle(
                      color: context.tokens.accentInk,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => setState(() {
              _source = null;
              _listing = null;
              _sizeCode = '';
            }),
            child: Text(l10n.shipChange),
          ),
        ],
      ),
    );
  }

  /// The picked item's own photo where it has one, the generic glyph otherwise.
  ///
  /// Somebody arriving here has usually just been looking at the product, and
  /// a title alone asks them to take on trust that the right one came through.
  /// Its picture answers that without being read.
  ///
  /// [Listing.primaryImageUrl] is deliberately not used: with no images it
  /// returns a placeholder hosted on a third-party service, which is a network
  /// round trip to be told there is no picture. The count is already here, so
  /// ask it first, and fall back to the glyph if the image itself fails.
  Widget _itemLeading() {
    final Widget icon = _source == ShippingSource.mambanda
        ? const BrandBag()
        : Icon(Icons.link_rounded, color: context.tokens.accentInk);

    final listing = _listing;
    if (listing == null || listing.imagePaths.isEmpty) return icon;

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        listing.primaryImageUrl,
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => icon,
      ),
    );
  }

  // ── What it is ─────────────────────────────────────────────────────────────

  List<Widget> _itemSection() {
    final l10n = context.l10n;
    // The Mambanda path skips this entirely: the listing already carries a
    // title, a description and photos.
    if (_source == ShippingSource.mambanda) {
      if (_listing != null) return const [SizedBox(height: 10)];
      return [
        const SizedBox(height: 14),
        OutlinedButton.icon(
          key: _keys[ShippingField.item],
          onPressed: _pickListing,
          icon: const Icon(Icons.search_rounded),
          label: Text(l10n.shipPickProduct),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
          ),
        ),
      ];
    }

    return [
      const SizedBox(height: 18),
      TextFormField(
        controller: _url,
        keyboardType: TextInputType.url,
        onChanged: (_) => setState(() {}),
        decoration: _field(l10n.shipLinkLabelOptional, hint: l10n.shipLinkHint),
      ),
      _photoRail(),
    ];
  }

  Widget _photoRail() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shipPhotosLabel,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        Text(
          l10n.shipPhotosHint,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Tappable(
                onTap: _addPhotos,
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.add_a_photo_outlined),
                ),
              ),
              for (var i = 0; i < _photos.length; i++)
                Stack(
                  children: [
                    Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: LocalImage(
                        _photos[i].path,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 14,
                      child: Tappable(
                        onTap: () => setState(() => _photos.removeAt(i)),
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.black54,
                          child: Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Category and size ──────────────────────────────────────────────────────

  List<Widget> _sizeSection() {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final sizes = _sizes;
    final selected = _categories
        .where((c) => c.slug == _categorySlug)
        .firstOrNull;

    return [
      const SizedBox(height: 18),
      // No separate label above these: a DropdownButtonFormField carries its
      // own, and on screen the two read as the question asked twice.
      Container(
        key: _keys[ShippingField.category],
        child: _SearchableDropdown(
          label: l10n.shipCategoryLabel,
          hint: l10n.shipChooseCategory,
          selected: selected?.slug ?? '',
          entries: [
            for (final c in _categories) (c.slug, c.displayLabel(locale)),
          ],
          onPick: (slug) => setState(() {
            _categorySlug = slug;
            // The sizes are per category, so a code chosen under the old one is
            // not necessarily on the new list.
            _sizeCode = '';
          }),
        ),
      ),
      const SizedBox(height: 18),
      Container(key: _keys[ShippingField.size], child: const SizedBox.shrink()),
      if (sizes.isEmpty)
        // No catalogue, or a category nothing was written for. Never a wall:
        // they describe it and we sort it out in the conversation.
        TextFormField(
          key: _keys[ShippingField.sizeCustom],
          controller: _sizeCustom,
          onChanged: (_) => setState(() {}),
          decoration: _field(
            l10n.shipSizeCustomLabel,
            hint: l10n.shipSizeNoPresets,
          ),
        )
      else ...[
        DropdownButtonFormField<String>(
          // Keyed on the value: the quote can fill the size in after build.
          key: ValueKey('size-$_categorySlug-$_sizeCode'),
          initialValue: _sizeCode.isEmpty ? null : _sizeCode,
          isExpanded: true,
          decoration: _field(l10n.shipSizeLabel),
          hint: Text(l10n.shipSizeChoose),
          items: [
            for (final size in sizes)
              DropdownMenuItem(
                value: size.code,
                child: Text(size.labelFor(locale)),
              ),
            DropdownMenuItem(
              value: ShippingDraft.customSize,
              child: Text(l10n.shipSizeOther),
            ),
          ],
          onChanged: (code) {
            if (code != null) setState(() => _sizeCode = code);
          },
        ),
        // The hint is the whole point of the presets: "medium box" means
        // nothing, "medium box — about a microwave" is a decision.
        if (_hintFor(_sizeCode, locale) != null) ...[
          const SizedBox(height: 6),
          Text(
            _hintFor(_sizeCode, locale)!,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (_sizeCode == ShippingDraft.customSize) ...[
          const SizedBox(height: 10),
          TextFormField(
            key: _keys[ShippingField.sizeCustom],
            controller: _sizeCustom,
            onChanged: (_) => setState(() {}),
            decoration: _field(
              l10n.shipSizeCustomLabel,
              hint: l10n.shipSizeCustomHint,
            ),
            validator: (_) => _draft.missing.contains(ShippingField.sizeCustom)
                ? l10n.shipSizeCustomRequired
                : null,
          ),
        ],
      ],
    ];
  }

  String? _hintFor(String code, Locale locale) {
    if (code.isEmpty) return null;
    return _options.sizes[code]?.hintFor(locale);
  }

  List<Widget> _pickupContactFields() {
    final l10n = context.l10n;
    final from = _from;
    final lang = Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';
    return [
      // The place is already chosen; this only adds what the rider looks for.
      if (from != null && _listing == null) ...[
        _PlaceRow(
          label: l10n.shipPickUpFrom,
          line: from.line(lang),
          onChange: _pickFrom,
        ),
        const SizedBox(height: 12),
      ],
      TextFormField(
        controller: _pickupAddress,
        decoration: from != null
            ? _field(l10n.shipPickupDirectionsLabel, hint: l10n.shipPickupDirectionsHint)
            : _field(l10n.shipPickupAddressLabel, hint: l10n.shipPickupAddressHint),
      ),
      const SizedBox(height: 12),
      TextFormField(
        controller: _pickupName,
        decoration: _field(
          l10n.shipPickupNameLabel,
          hint: l10n.shipPickupNameHint,
        ),
      ),
      const SizedBox(height: 12),
      TextFormField(
        controller: _pickupPhone,
        keyboardType: TextInputType.phone,
        decoration: _field(l10n.shipPickupPhoneLabel),
      ),
    ];
  }

  List<Widget> _deliveryContactFields() {
    final l10n = context.l10n;
    final to = _to;
    final lang = Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';
    return [
      // Where it goes was answered on the price step: show it, don't ask again.
      if (to != null) ...[
        _PlaceRow(
          label: l10n.shipDeliverTo,
          line: to.line(lang),
          onChange: () async {
            final before = _to;
            await _pickTo();
            // A new end changes the price; go back and show the new one.
            if (!mounted || identical(before, _to)) return;
            setState(() => _step = ShippingStep.quote);
            _fetchQuote();
          },
        ),
        const SizedBox(height: 12),
      ],
      TextFormField(
        controller: _name,
        decoration: _field(l10n.shipReceiverNameLabel, hint: l10n.shipDeliveryNameHint),
      ),
      const SizedBox(height: 12),
      TextFormField(
        key: _keys[ShippingField.phone],
        controller: _phone,
        keyboardType: TextInputType.phone,
        onChanged: (_) => setState(() {}),
        decoration: _field(l10n.shipReceiverPhoneLabel),
        validator: (_) => _draft.missing.contains(ShippingField.phone)
            ? l10n.shipPhoneRequired
            : null,
      ),
      const SizedBox(height: 12),
      TextFormField(
        controller: _address,
        decoration: to != null
            ? _field(l10n.shipRiderDirectionsLabel, hint: l10n.shipRiderDirectionsHint)
            : _field(l10n.shipAddressLabel, hint: l10n.shipAddressHint),
      ),
    ];
  }

  InputDecoration _field(String label, {String? hint}) => InputDecoration(
    labelText: label,
    hintText: hint,
    counterText: '',
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}

/// Four dots and their names. Done ones are filled, the current one is lit,
/// and only a step already reached can be tapped — back, never a skip.
class _StepHeader extends StatelessWidget {
  const _StepHeader({
    required this.current,
    required this.furthest,
    required this.onTap,
  });

  final ShippingStep current;
  final ShippingStep furthest;
  final void Function(ShippingStep) onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final labels = {
      ShippingStep.item: l10n.shipStepItem,
      ShippingStep.quote: l10n.shipStepQuote,
      ShippingStep.confirm: l10n.shipStepConfirm,
    };
    return Row(
      children: [
        for (final step in ShippingStep.values) ...[
          if (step != ShippingStep.values.first)
            Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.only(bottom: 18),
                color: step.index <= current.index
                    ? tokens.accentFill
                    : scheme.outlineVariant,
              ),
            ),
          Tappable(
            onTap: step.index <= furthest.index && step != current
                ? () => onTap(step)
                : null,
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: step.index <= current.index
                        ? tokens.accentFill
                        : scheme.surfaceContainerHighest,
                    border: step == current
                        ? Border.all(color: tokens.accentInk, width: 2)
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: step.index < current.index
                      ? Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: tokens.onAccentFill,
                        )
                      : Text(
                          '${step.index + 1}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: step.index <= current.index
                                ? tokens.onAccentFill
                                : scheme.onSurfaceVariant,
                          ),
                        ),
                ),
                const SizedBox(height: 4),
                Text(
                  labels[step]!,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: step == current
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: step == current
                        ? tokens.accentInk
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// One way to send it: who, how fast (as a promise), what it costs, and why
/// it is on top (recommended, cheapest, fastest, the seller's own courier).
class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.option,
    required this.currency,
    required this.selected,
    required this.onTap,
  });

  final QuoteOption option;
  final String currency;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final o = option;
    final when = o.promiseLabel ?? o.etaLabel;
    final badges = [
      for (final b in o.badges)
        switch (b) {
          'seller_courier' => l10n.shipBadgeSellerCourier,
          'recommended' => l10n.shipBadgeRecommended,
          'cheapest' => l10n.shipBadgeCheapest,
          'fastest' => l10n.shipBadgeFastest,
          _ => null,
        },
    ].whereType<String>().toList();
    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: Key('ship-option-${o.key}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? tokens.accentInk : Colors.transparent, width: 2),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: scheme.surface,
                backgroundImage: o.logoUrl != null ? NetworkImage(o.logoUrl!) : null,
                child: o.logoUrl == null
                    ? Text(
                        o.carrierName.isEmpty ? '?' : o.carrierName.characters.first.toUpperCase(),
                        style: TextStyle(fontWeight: FontWeight.w800, color: tokens.accentInk),
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      o.serviceName.isEmpty ? o.carrierName : '${o.carrierName} · ${o.serviceName}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    if (when != null) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 14, color: scheme.onSurfaceVariant),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(when, style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
                          ),
                        ],
                      ),
                    ],
                    if (o.discountLabel != null && o.discountCents > 0) ...[
                      const SizedBox(height: 3),
                      Text(
                        l10n.shipDiscountLine(o.discountLabel!, formatPrice(o.discountCents, currency: currency)),
                        style: const TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w600),
                      ),
                    ],
                    if (badges.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          for (final b in badges)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: b == l10n.shipBadgeRecommended ? tokens.accentFill : scheme.surface,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                b,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: b == l10n.shipBadgeRecommended ? tokens.onAccentFill : scheme.onSurface,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatPrice(o.priceCents, currency: currency),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: tokens.accentInk),
                  ),
                  Text(l10n.shipPayOnDelivery, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 6),
                  Icon(
                    selected ? Icons.check_circle : Icons.circle_outlined,
                    color: selected ? tokens.accentInk : scheme.outlineVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the price step shows when the catalogue cannot price the route.
class _ManualQuoteCard extends StatelessWidget {
  const _ManualQuoteCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 28,
            color: context.tokens.accentInk,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.shipQuoteManualTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.shipQuoteManualBody,
                  style: TextStyle(
                    fontSize: 13,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The request, read back before it is sent.
/// The item and the delivery, and the one total paid at the door. When the
/// item is paid to the shop directly, it says so and the rider's total is the
/// delivery alone; when the price is agreed in the chat, or the desk prices
/// the trip, it says that instead of adding up numbers nobody has.
class _PayBox extends StatelessWidget {
  const _PayBox({
    required this.itemCents,
    required this.way,
    required this.deliveryCents,
    required this.cashFeeCents,
    required this.currency,
  });

  final int? itemCents;

  /// `door` or `direct`.
  final String way;
  final int? deliveryCents;
  final int cashFeeCents;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final item = itemCents;
    final delivery = deliveryCents;
    final direct = way == 'direct';
    final total = delivery == null
        ? null
        : direct
        ? delivery
        : (item == null ? null : item + delivery + cashFeeCents);
    Widget line(String label, String value, {bool strong = false}) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: strong ? 15 : 13, fontWeight: strong ? FontWeight.w800 : FontWeight.w500),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: strong ? 16 : 13,
                fontWeight: strong ? FontWeight.w800 : FontWeight.w600,
                color: strong ? tokens.accentInk : null,
              ),
            ),
          ),
        ],
      ),
    );
    final String note;
    if (delivery == null) {
      note = l10n.shipPayDeliveryLater;
    } else if (direct) {
      note = l10n.shipPayDirectNote;
    } else {
      note = item == null ? l10n.shipPayDoorNoteAgreed : l10n.shipPayDoorNote;
    }
    return Container(
      key: const Key('ship-pay-box'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.payments_outlined, size: 18, color: tokens.accentInk),
              const SizedBox(width: 8),
              Text(l10n.shipPayTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          line(
            l10n.shipPayItem,
            direct
                ? l10n.shipPayItemDirect
                : (item == null ? l10n.shipPayItemAgreed : formatPrice(item, currency: currency)),
          ),
          line(l10n.shipPayDelivery, delivery == null ? l10n.shipSummaryPriceManual : formatPrice(delivery, currency: currency)),
          if (!direct && cashFeeCents > 0) line(l10n.shipPayCashFee, formatPrice(cashFeeCents, currency: currency)),
          if (total != null) ...[
            const Divider(height: 16),
            line(l10n.shipPayTotalDoor, formatPrice(total, currency: currency), strong: true),
          ],
          const SizedBox(height: 4),
          Text(note, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

/// "How do you want to pay for the item?" — only when the shop allows both.
class _ItemWayPicker extends StatelessWidget {
  const _ItemWayPicker({required this.way, required this.doorTotal, required this.directTotal, required this.onChanged});

  final String way;
  final String? doorTotal;
  final String directTotal;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    Widget card(String value, IconData icon, String title, String body, String? amount) {
      final selected = way == value;
      return Material(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          key: Key('ship-item-way-$value'),
          borderRadius: BorderRadius.circular(14),
          onTap: onChanged == null ? null : () => onChanged!(value),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: selected ? tokens.accentInk : Colors.transparent, width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: tokens.accentInk),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(body, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
                    ],
                  ),
                ),
                if (amount != null) ...[
                  const SizedBox(width: 8),
                  Text(amount, style: TextStyle(fontWeight: FontWeight.w800, color: tokens.accentInk)),
                ],
                const SizedBox(width: 6),
                Icon(selected ? Icons.check_circle : Icons.circle_outlined, color: selected ? tokens.accentInk : scheme.outlineVariant),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.shipWayTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        card('door', Icons.payments_outlined, l10n.shipWayDoor, l10n.shipWayDoorBody, doorTotal),
        const SizedBox(height: 8),
        card('direct', Icons.handshake_outlined, l10n.shipWayDirect, l10n.shipWayDirectBody, directTotal),
      ],
    );
  }
}

/// When money moves: nothing now, the pickup, then the door.
class _WhenBox extends StatelessWidget {
  const _WhenBox({required this.doorLine});

  final String doorLine;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    final steps = [
      (Icons.hourglass_empty, l10n.shipWhenNow),
      (Icons.storefront_outlined, l10n.shipWhenPickup),
      (Icons.home_outlined, doorLine),
    ];
    return Container(
      key: const Key('ship-when-box'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.shipWhenTitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          for (final (i, (icon, text)) in steps.indexed)
            Padding(
              padding: EdgeInsets.only(bottom: i == steps.length - 1 ? 0 : 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 18, color: i == steps.length - 1 ? tokens.accentInk : scheme.onSurfaceVariant),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(fontSize: 13, fontWeight: i == steps.length - 1 ? FontWeight.w700 : FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.rows, this.price, this.priceLabel});

  final List<(String, String)> rows;

  /// "Delivery" from a product, where the item is priced separately below.
  final String? priceLabel;

  /// Null on the manual path, where the desk names the price later.
  final String? price;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.shipSummaryTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          for (final (label, value) in rows)
            if (value.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 84,
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 12,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        value,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          const Divider(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 84,
                child: Text(
                  priceLabel ?? l10n.shipSummaryPrice,
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                child: price == null
                    ? Text(
                        l10n.shipSummaryPriceManual,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            price!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: tokens.accentInk,
                            ),
                          ),
                          Text(
                            l10n.shipCodBannerBody,
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PathCard extends StatelessWidget {
  const _PathCard({
    this.icon,
    this.mark,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData? icon;

  /// Drawn instead of [icon] — the brand's bag, for the Mambanda path.
  final Widget? mark;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              mark ?? Icon(icon, size: 28, color: context.tokens.accentInk),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      body,
                      style: TextStyle(
                        fontSize: 13,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// An end that was already chosen, shown read-only with a way to change it.
class _PlaceRow extends StatelessWidget {
  const _PlaceRow({required this.label, required this.line, required this.onChange});

  final String label;
  final String line;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
        child: Row(
          children: [
            Icon(Icons.place_outlined, color: context.tokens.accentInk),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 2),
                  Text(line, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            TextButton(onPressed: onChange, child: Text(context.l10n.addrChange)),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}

/// A dropdown you can type into.
///
/// Once a list is thirty entries long, picking from it by scrolling is worse
/// than typing three letters — and both places and the category list are past
/// that. Material's [DropdownMenu] does the filtering itself, so this is a
/// wrapper for the styling and for the one behaviour it does not give free:
/// keeping the visible text in step when the chosen value is changed from
/// outside, which happens when a listing prefills the form.
class _SearchableDropdown extends StatefulWidget {
  const _SearchableDropdown({
    required this.label,
    required this.selected,
    required this.entries,
    required this.onPick,
    this.hint,
  });

  final String label;
  final String? hint;

  /// The chosen code, or empty for nothing chosen.
  final String selected;

  /// (code, label) in the order they should appear.
  final List<(String, String)> entries;

  final void Function(String code) onPick;

  @override
  State<_SearchableDropdown> createState() => _SearchableDropdownState();
}

class _SearchableDropdownState extends State<_SearchableDropdown> {
  late final TextEditingController _text = TextEditingController(
    text: _labelFor(widget.selected),
  );
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  /// Leaving the field with a half-typed search puts the chosen label back,
  /// so the box never reads "pho" for something that is still "Phones".
  void _onFocus() {
    if (_focus.hasFocus) return;
    final label = _labelFor(widget.selected);
    if (label.isNotEmpty && _text.text != label) _text.text = label;
  }

  /// A field that already holds a value starts empty when tapped, so typing
  /// replaces rather than appends: "TV & audio" + "phone" is "TV & audiophone",
  /// which matches nothing, shows no menu, and lets the next tap land on
  /// whatever sits underneath. Clearing rather than selecting-all on purpose —
  /// a programmatic selection range on an unfocused field pulled focus back
  /// to it on the next rebuild, which sent keystrokes meant for another box
  /// into this one.
  void _onPointerDown(PointerDownEvent _) {
    if (!_focus.hasFocus && _text.text.isNotEmpty) _text.clear();
  }

  String _labelFor(String code) {
    for (final (value, label) in widget.entries) {
      if (value == code) return label;
    }
    return '';
  }

  @override
  void didUpdateWidget(covariant _SearchableDropdown old) {
    super.didUpdateWidget(old);
    // The field is editable, so DropdownMenu will not correct it on its own.
    // Without this, prefilling from a listing left the old text on screen.
    if (widget.selected != old.selected ||
        widget.entries.length != old.entries.length) {
      final label = _labelFor(widget.selected);
      if (label.isNotEmpty && label != _text.text) _text.text = label;
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: _onPointerDown,
      child: DropdownMenu<String>(
        controller: _text,
        focusNode: _focus,
        initialSelection: widget.selected.isEmpty ? null : widget.selected,
        enableFilter: true,
        requestFocusOnTap: true,
        // Fill the column like every other field on this form does.
        expandedInsets: EdgeInsets.zero,
        menuHeight: 320,
        label: Text(widget.label),
        hintText: widget.hint,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        dropdownMenuEntries: [
          for (final (value, label) in widget.entries)
            DropdownMenuEntry(value: value, label: label),
        ],
        onSelected: (code) {
          if (code != null) widget.onPick(code);
        },
      ),
    );
  }
}
