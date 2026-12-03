import 'package:flutter/material.dart';

import '../../api/api_client.dart';
import '../../api/places.dart';
import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_tokens.dart';
import 'address_picker_screen.dart';

/// The caller's saved places. The default one is where delivery prices are
/// worked out to the moment a product's delivery screen opens.
class AddressBookScreen extends StatefulWidget {
  const AddressBookScreen({super.key});

  @override
  State<AddressBookScreen> createState() => _AddressBookScreenState();
}

class _AddressBookScreenState extends State<AddressBookScreen> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    PlacesRepository.instance.loadAddresses(force: true).whenComplete(() {
      if (mounted) setState(() => _loading = false);
    });
  }

  String get _lang => Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';

  Future<void> _add() async {
    await pickAddress(context, title: context.l10n.addrAdd, showSaved: false, initialLabel: 'Home');
  }

  Future<void> _edit(Address a) async {
    final picked = await pickAddress(
      context,
      title: a.label ?? context.l10n.addrEdit,
      initial: PickedPlace(place: a.place ?? Place(id: a.placeId ?? '', kind: 'place', name: ''), lat: a.lat, lng: a.lng, street: a.street, details: a.details),
      saveMode: AddressSaveMode.none,
      showSaved: false,
    );
    if (picked == null || !mounted) return;
    await _guard(() => PlacesRepository.instance.updateAddress(a.id, picked, label: a.label));
  }

  Future<void> _delete(Address a) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.addrDeleteConfirm),
        content: Text(a.line(_lang)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.addrCancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.addrDelete)),
        ],
      ),
    );
    if (ok == true) await _guard(() => PlacesRepository.instance.deleteAddress(a.id));
  }

  Future<void> _guard(Future<void> Function() run) async {
    try {
      await run();
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.code == 'network' ? e.message : context.l10n.addrSaveFailed), backgroundColor: AppColors.danger),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.addrBookTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: Text(l10n.addrAdd),
      ),
      body: ValueListenableBuilder<List<Address>>(
        valueListenable: PlacesRepository.instance.addresses,
        builder: (context, list, _) {
          if (_loading && list.isEmpty) return const Center(child: CircularProgressIndicator());
          if (list.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(l10n.addrEmpty, textAlign: TextAlign.center, style: TextStyle(color: scheme.onSurfaceVariant)),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 96),
            itemCount: list.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final a = list[i];
              return ListTile(
                leading: Icon(addressLabelIcon(a.label), color: context.tokens.accentInk),
                title: Row(
                  children: [
                    Flexible(child: Text(a.label ?? a.line(_lang), overflow: TextOverflow.ellipsis)),
                    if (a.isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: context.tokens.accentFill, borderRadius: BorderRadius.circular(6)),
                        child: Text(l10n.addrDefault, style: TextStyle(fontSize: 11, color: context.tokens.onAccentFill)),
                      ),
                    ],
                  ],
                ),
                subtitle: Text(
                  [a.line(_lang), if (a.details != null) a.details!].join('\n'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => _edit(a),
                trailing: PopupMenuButton<String>(
                  onSelected: (v) => switch (v) {
                    'default' => _guard(() => PlacesRepository.instance.makeDefault(a)),
                    'edit' => _edit(a),
                    _ => _delete(a),
                  },
                  itemBuilder: (_) => [
                    if (!a.isDefault) PopupMenuItem(value: 'default', child: Text(l10n.addrMakeDefault)),
                    PopupMenuItem(value: 'edit', child: Text(l10n.addrEdit)),
                    PopupMenuItem(value: 'delete', child: Text(l10n.addrDelete)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// The seller dashboard's row for the shop's pickup address.
class ShopPickupTile extends StatefulWidget {
  const ShopPickupTile({super.key});

  @override
  State<ShopPickupTile> createState() => _ShopPickupTileState();
}

class _ShopPickupTileState extends State<ShopPickupTile> {
  Address? _address;
  bool _hasStore = true;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final r = await PlacesRepository.instance.storePickup();
      if (!mounted) return;
      setState(() {
        _address = r.address;
        _hasStore = r.hasStore;
        _loaded = true;
      });
    } catch (_) {
      if (mounted) setState(() => _loaded = true);
    }
  }

  Future<void> _set() async {
    final a = _address;
    final picked = await pickAddress(
      context,
      title: context.l10n.addrShopPickupTitle,
      initial: a?.place == null
          ? null
          : PickedPlace(place: a!.place!, lat: a.lat, lng: a.lng, street: a.street, details: a.details),
      saveMode: AddressSaveMode.store,
      showSaved: false,
    );
    if (picked == null || !mounted) return;
    setState(() => _address = picked.address ?? _address);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.addrShopPickupSaved)));
  }

  @override
  Widget build(BuildContext context) {
    if (_loaded && !_hasStore) return const SizedBox.shrink();
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en';
    final a = _address;
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        key: const Key('shop-pickup-tile'),
        leading: Icon(Icons.storefront_outlined, color: context.tokens.accentInk),
        title: Text(l10n.addrShopPickupTitle),
        subtitle: Text(
          !_loaded ? l10n.addrShopPickupHint : (a == null ? l10n.addrShopPickupNotSet : a.line(lang)),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: _set,
      ),
    );
  }
}
