/// Where the app's map pictures come from.
///
/// Raster tiles drawn from OpenStreetMap data. CARTO's basemaps are the
/// default because flutter_map draws raster tiles natively. The portal and
/// admin use OpenFreeMap's vector style, which would need a vector renderer
/// here. CARTO's free tier is meant for low volume. Before the map sees real
/// traffic, point MAP_TILE_URL at a keyed provider (MapTiler, Stadia) or our
/// own tiles:
///
///   flutter build appbundle --dart-define=MAP_TILE_URL=https://…/{z}/{x}/{y}.png
library;

const _override = String.fromEnvironment('MAP_TILE_URL');
const _overrideDark = String.fromEnvironment('MAP_TILE_URL_DARK');

String mapTileUrl({required bool dark}) {
  if (dark && _overrideDark.isNotEmpty) return _overrideDark;
  if (_override.isNotEmpty) return _override;
  return dark
      ? 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png'
      : 'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png';
}

const mapTileSubdomains = ['a', 'b', 'c', 'd'];

const mapAttribution = '© OpenStreetMap contributors · © CARTO';
