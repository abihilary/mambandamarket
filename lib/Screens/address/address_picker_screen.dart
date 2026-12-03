import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../api/api_client.dart';
import '../../api/location_service.dart';
import '../../api/places.dart';
import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_tokens.dart';
import 'map_tiles.dart';

/// What happens to the place once chosen.
enum AddressSaveMode {
  /// Hand it back; offer "Save as" Home / Work / Shop.
  optional,

  /// Hand it back without saving (editing an address, a one-off sender).
  none,

  /// Save it as the shop's pickup address (PUT /me/store/pickup-address).
  store,
}

/// Opens the picker and returns the chosen place, or null when they backed out.
Future<PickedPlace?> pickAddress(
  BuildContext context, {
  String? title,
  PickedPlace? initial,
  AddressSaveMode saveMode = AddressSaveMode.optional,
  bool showSaved = true,
  String? initialLabel,
}) =>
    Navigator.of(context).push<PickedPlace>(
      MaterialPageRoute(
        builder: (_) => AddressPickerScreen(
          title: title,
          initial: initial,
          saveMode: saveMode,
          showSaved: showSaved,
          initialLabel: initialLabel,
        ),
      ),
    );

/// Search first, like a ride app: type a quarter, a rue or a landmark, then
/// nudge the pin onto the door. "Use my location" asks the map what is under
/// the phone. The map is never the only way in: on a bad line the search list
/// still works, and a place picked there is enough to quote.
class AddressPickerScreen extends StatefulWidget {
  const AddressPickerScreen({
    super.key,
    this.title,
    this.initial,
    this.saveMode = AddressSaveMode.optional,
    this.showSaved = true,
    this.initialLabel,
  });

  final String? title;
  final PickedPlace? initial;
  final AddressSaveMode saveMode;
  final bool showSaved;
  final String? initialLabel;

  @override
  State<AddressPickerScreen> createState() => _AddressPickerScreenState();
}

class _AddressPickerScreenState extends State<AddressPickerScreen> {
  static const _douala = LatLng(4.0511, 9.7679);

  final _query = TextEditingController();
  final _street = TextEditingController();
  final _details = TextEditingController();
  final _searchFocus = FocusNode();
  final _map = MapController();

  Timer? _searchDebounce;
  Timer? _reverseDebounce;
  int _searchGen = 0;
  int _reverseGen = 0;

  List<Place> _results = const [];
  bool _searching = false;
  bool _locating = false;
  bool _reversing = false;
  bool _saving = false;
  bool _suggested = false;

  /// Null while they are still searching; set once a place is picked.
  Place? _place;
  LatLng? _pin;

  /// Home / Work / Shop, or null for "don't save".
  String? _label;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    if (i != null && i.place.id.isNotEmpty) {
      _place = i.place;
      _pin = i.lat != null && i.lng != null
          ? LatLng(i.lat!, i.lng!)
          : (i.place.hasPoint ? LatLng(i.place.lat!, i.place.lng!) : null);
      _street.text = i.street ?? '';
      _details.text = i.details ?? '';
    }
    _label = widget.initialLabel;
    if (widget.showSaved) PlacesRepository.instance.loadAddresses().then((_) => mounted ? setState(() {}) : null);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _reverseDebounce?.cancel();
    _query.dispose();
    _street.dispose();
    _details.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  String get _lang => Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';

  // ── Search ───────────────────────────────────────────────────────────────

  void _onQuery(String q) {
    _searchDebounce?.cancel();
    setState(() => _suggested = false);
    if (q.trim().length < 2) {
      setState(() {
        _results = const [];
        _searching = false;
      });
      return;
    }
    setState(() => _searching = true);
    _searchDebounce = Timer(const Duration(milliseconds: 280), () async {
      final gen = ++_searchGen;
      final near = _pin ?? _cachedPoint;
      final found = await PlacesRepository.instance.search(q, lat: near?.latitude, lng: near?.longitude);
      if (!mounted || gen != _searchGen) return;
      setState(() {
        _results = found;
        _searching = false;
      });
    });
  }

  LatLng? get _cachedPoint {
    final c = LocationService.instance.cached;
    return c == null ? null : LatLng(c.lat, c.lng);
  }

  void _choose(Place p) {
    FocusScope.of(context).unfocus();
    setState(() {
      _place = p;
      _pin = p.hasPoint ? LatLng(p.lat!, p.lng!) : (_pin ?? _douala);
      // A street from the search is the street; anything else keeps what
      // they typed.
      if (p.kind == 'street') _street.text = p.name;
      _query.clear();
      _results = const [];
    });
    _moveMap();
  }

  void _moveMap() {
    final pin = _pin;
    if (pin == null) return;
    // The map may not be built yet on the frame the place was picked.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        _map.move(pin, _place?.kind == 'city' ? 13 : 17);
      } catch (_) {}
    });
  }

  Future<void> _suggest() async {
    final name = _query.text.trim();
    if (name.length < 2) return;
    try {
      final near = _pin ?? _cachedPoint;
      await PlacesRepository.instance.propose(name: name, lat: near?.latitude, lng: near?.longitude);
      if (!mounted) return;
      setState(() => _suggested = true);
      _toast(context.l10n.addrSuggested);
    } on ApiException catch (e) {
      _toast(e.message, error: true);
    }
  }

  // ── My location and the pin ──────────────────────────────────────────────

  Future<void> _useMyLocation() async {
    setState(() => _locating = true);
    final outcome = await LocationService.instance.refresh();
    final c = LocationService.instance.cached;
    if (!mounted) return;
    if (outcome != LocationOutcome.ok || c == null) {
      setState(() => _locating = false);
      _toast(context.l10n.addrLocationFailed, error: true);
      return;
    }
    final place = await PlacesRepository.instance.reverse(c.lat, c.lng);
    if (!mounted) return;
    setState(() => _locating = false);
    if (place == null) {
      _toast(context.l10n.addrLocationFailed, error: true);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _place = place;
      _pin = LatLng(c.lat, c.lng);
      _query.clear();
      _results = const [];
    });
    _moveMap();
  }

  void _onCamera(MapCamera camera, bool hasGesture) {
    if (!hasGesture) return;
    _pin = camera.center;
    _reverseDebounce?.cancel();
    _reverseDebounce = Timer(const Duration(milliseconds: 550), () => _reverse(camera.center));
  }

  Future<void> _reverse(LatLng at) async {
    final gen = ++_reverseGen;
    setState(() => _reversing = true);
    final place = await PlacesRepository.instance.reverse(at.latitude, at.longitude);
    if (!mounted || gen != _reverseGen) return;
    setState(() {
      _reversing = false;
      if (place != null) {
        final streetWasThePlace = _place?.kind == 'street' && _street.text == _place?.name;
        _place = place;
        if (place.kind == 'street') {
          _street.text = place.name;
        } else if (streetWasThePlace) {
          _street.clear();
        }
      }
    });
  }

  // ── Done ─────────────────────────────────────────────────────────────────

  Future<void> _confirm() async {
    final place = _place;
    if (place == null || _saving) return;
    final picked = PickedPlace(
      place: place,
      lat: _pin?.latitude,
      lng: _pin?.longitude,
      street: _street.text.trim().isEmpty ? null : _street.text.trim(),
      details: _details.text.trim().isEmpty ? null : _details.text.trim(),
    );
    if (widget.saveMode == AddressSaveMode.none || (widget.saveMode == AddressSaveMode.optional && _label == null)) {
      Navigator.pop(context, picked);
      return;
    }
    setState(() => _saving = true);
    try {
      final saved = widget.saveMode == AddressSaveMode.store
          ? await PlacesRepository.instance.setStorePickup(picked)
          : await PlacesRepository.instance.saveAddress(picked, label: _label);
      if (!mounted) return;
      Navigator.pop(
        context,
        saved == null
            ? picked
            : PickedPlace(
                place: saved.place ?? place,
                lat: picked.lat,
                lng: picked.lng,
                street: picked.street,
                details: picked.details,
                address: saved,
              ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      _toast(e.code == 'network' ? e.message : context.l10n.addrSaveFailed, error: true);
    }
  }

  void _toast(String m, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(m), backgroundColor: error ? AppColors.danger : null),
    );
  }

  // ── UI ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final searching = _place == null || _query.text.isNotEmpty || _searchFocus.hasFocus;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title ?? l10n.addrPickTitle)),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                key: const Key('addr-search'),
                controller: _query,
                focusNode: _searchFocus,
                autofocus: _place == null,
                textInputAction: TextInputAction.search,
                onChanged: _onQuery,
                onTap: () => setState(() {}),
                decoration: InputDecoration(
                  hintText: l10n.addrSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.text.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _query.clear();
                            _onQuery('');
                            if (_place != null) FocusScope.of(context).unfocus();
                          },
                        ),
                ),
              ),
            ),
            Expanded(child: searching ? _searchList() : _pinView()),
          ],
        ),
      ),
    );
  }

  Widget _searchList() {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final q = _query.text.trim();
    final saved = widget.showSaved && q.isEmpty ? PlacesRepository.instance.addresses.value : const <Address>[];
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        ListTile(
          key: const Key('addr-my-location'),
          leading: _locating
              ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
              : Icon(Icons.my_location, color: context.tokens.accentInk),
          title: Text(_locating ? l10n.addrLocating : l10n.addrUseMyLocation),
          onTap: _locating ? null : _useMyLocation,
        ),
        if (saved.isNotEmpty) ...[
          _Header(l10n.addrSaved),
          for (final a in saved)
            ListTile(
              leading: Icon(_labelIcon(a.label)),
              title: Text(a.label ?? a.line(_lang)),
              subtitle: Text(a.line(_lang), maxLines: 1, overflow: TextOverflow.ellipsis),
              onTap: () => Navigator.pop(context, PickedPlace.fromAddress(a)),
            ),
        ],
        if (_searching) const LinearProgressIndicator(minHeight: 2),
        for (final p in _results)
          ListTile(
            leading: Icon(_kindIcon(p.kind)),
            title: Text(p.nameIn(_lang)),
            subtitle: p.contextLine() == null ? null : Text(p.contextLine()!, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () => _choose(p),
          ),
        if (q.length >= 2 && !_searching && _results.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(l10n.addrNoResults, style: TextStyle(color: scheme.onSurfaceVariant)),
          ),
        if (q.length >= 2 && !_searching && !_suggested)
          ListTile(
            leading: const Icon(Icons.add_location_alt_outlined),
            title: Text(l10n.addrSuggest(q)),
            onTap: _suggest,
          ),
      ],
    );
  }

  Widget _pinView() {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final place = _place!;
    final ctxLine = place.contextLine();
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              FlutterMap(
                mapController: _map,
                options: MapOptions(
                  initialCenter: _pin ?? _douala,
                  initialZoom: place.kind == 'city' ? 13 : 17,
                  minZoom: 5,
                  maxZoom: 19,
                  onPositionChanged: _onCamera,
                  interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
                ),
                children: [
                  TileLayer(
                    urlTemplate: mapTileUrl(dark: dark),
                    subdomains: mapTileSubdomains,
                    retinaMode: RetinaMode.isHighDensity(context),
                    userAgentPackageName: 'com.mabanda.mambandamarket',
                  ),
                  SimpleAttributionLayer.singleLink(
                    text: mapAttribution,
                    textStyle: const TextStyle(fontSize: 11),
                    backgroundColor: scheme.surface.withValues(alpha: 0.8),
                  ),
                ],
              ),
              // The pin stays in the middle; the map moves under it.
              IgnorePointer(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: Icon(Icons.location_on, size: 44, color: AppColors.danger, shadows: const [Shadow(blurRadius: 6, color: Colors.black38)]),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                top: 12,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: scheme.surface.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(_reversing ? l10n.addrFinding : l10n.addrMovePin, style: const TextStyle(fontSize: 12)),
                  ),
                ),
              ),
              Positioned(
                right: 12,
                bottom: 28,
                child: FloatingActionButton.small(
                  heroTag: 'addr-locate',
                  onPressed: _locating ? null : _useMyLocation,
                  child: _locating
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.my_location),
                ),
              ),
            ],
          ),
        ),
        Material(
          color: scheme.surface,
          elevation: 8,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(_kindIcon(place.kind), color: context.tokens.accentInk),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(place.nameIn(_lang), key: const Key('addr-place-name'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          if (ctxLine != null)
                            Text(ctxLine, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: scheme.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        _searchFocus.requestFocus();
                        setState(() {});
                      },
                      child: Text(l10n.addrChange),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _street,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: l10n.addrStreet, isDense: true),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _details,
                  maxLength: 300,
                  decoration: InputDecoration(labelText: l10n.addrDetails, hintText: l10n.addrDetailsHint, isDense: true, counterText: ''),
                ),
                if (widget.saveMode == AddressSaveMode.optional) ...[
                  const SizedBox(height: 12),
                  Text(l10n.addrSaveAs, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final (value, text) in [
                        (null, l10n.addrDontSave),
                        ('Home', l10n.addrHome),
                        ('Work', l10n.addrWork),
                        ('Shop', l10n.addrShop),
                      ])
                        ChoiceChip(
                          label: Text(text),
                          selected: _label == value,
                          onSelected: (_) => setState(() => _label = value),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton(
                  key: const Key('addr-confirm'),
                  onPressed: _saving ? null : _confirm,
                  child: _saving
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(l10n.addrUseThis),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

IconData _kindIcon(String kind) => switch (kind) {
  'street' => Icons.signpost_outlined,
  'landmark' => Icons.place_outlined,
  'city' || 'region' || 'country' => Icons.location_city_outlined,
  _ => Icons.holiday_village_outlined,
};

IconData _labelIcon(String? label) => switch ((label ?? '').toLowerCase()) {
  'home' || 'maison' => Icons.home_outlined,
  'work' || 'travail' => Icons.work_outline,
  'shop' || 'boutique' => Icons.storefront_outlined,
  _ => Icons.bookmark_outline,
};

IconData addressLabelIcon(String? label) => _labelIcon(label);

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
    child: Text(
      text,
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}
