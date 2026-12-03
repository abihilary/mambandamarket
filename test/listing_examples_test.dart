import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/api/listing_examples.dart';
import 'package:mambandamarket/api/listing_guide.dart';
import 'package:mambandamarket/api/models.dart';

/// The live `attribute_schema` keys and option values, per top-level group
/// (the group's own fields and every leaf's), as of migration 0066. A key
/// mapped to null takes free text or a number. An example answer must use
/// these, or the details block would quietly drop it.
const _schemaByGroup = <String, Map<String, List<String>?>>{
  'elektronik': {
    'brand': null,
    'model': null,
    'colour': [
      'black',
      'white',
      'grey',
      'silver',
      'gold',
      'blue',
      'red',
      'green',
      'pink',
      'purple',
      'other',
    ],
    'storage_gb': ['16', '32', '64', '128', '256', '512', '1024'],
    'battery_health': null,
    'ram_gb': ['2', '3', '4', '6', '8', '12', '16', '32', '64'],
    'sim': ['physical', 'dual', 'sim_esim', 'esim'],
    'network': ['4g', '5g'],
    'unlocked': ['unlocked', 'locked'],
    'version': ['intl', 'us', 'eu', 'china', 'unknown'],
    'accounts_removed': null,
    'swap_ok': null,
    'checks': [
      'original_screen',
      'never_repaired',
      'biometrics_ok',
      'cameras_ok',
      'no_scratches',
      'keys_ok',
      'screen_ok',
      'hinges_ok',
      'webcam_ok',
      'windows_activated',
    ],
    'in_box': [
      'box',
      'charger',
      'cable',
      'earphones',
      'case',
      'receipt',
      'bag',
      'mouse',
    ],
    'form': ['laptop', 'desktop', 'all_in_one', 'tablet'],
    'cpu': [
      'celeron',
      'i3',
      'i5',
      'i7',
      'i9',
      'ryzen3',
      'ryzen5',
      'ryzen7',
      'apple_m',
      'other',
    ],
    'storage': [
      'ssd128',
      'ssd256',
      'ssd512',
      'ssd1tb',
      'hdd500',
      'hdd1tb',
      'ssd_hdd',
    ],
    'screen_in': null,
    'keyboard': ['azerty', 'qwerty'],
    'os': ['windows11', 'windows10', 'macos', 'chromeos', 'linux', 'none'],
    'battery': ['over3', '1to3', 'under1', 'mains'],
  },
  'mode': {
    'brand': null,
    'colours': [
      'black',
      'white',
      'grey',
      'beige',
      'brown',
      'red',
      'pink',
      'orange',
      'yellow',
      'green',
      'blue',
      'purple',
      'gold',
      'silver',
      'multicolour',
      'wax_print',
    ],
    'origin': ['new_shop', 'thrift', 'handmade'],
    'garment': [
      'dress',
      'top',
      'skirt',
      'trousers',
      'jeans',
      'set',
      'kaba',
      'traditional',
      'lingerie',
      'other',
      'shirt',
      't_shirt',
      'polo',
      'suit',
      'jacket',
    ],
    'sizes': ['XS', 'S', 'M', 'L', 'XL', 'XXL', 'XXXL', 'one_size'],
    'type': [
      'sneakers',
      'heels',
      'sandals',
      'slides',
      'boots',
      'dress',
      'loafers',
      'espadrilles',
      'other',
    ],
    'shoe_sizes_eu': [
      '35',
      '36',
      '37',
      '38',
      '39',
      '40',
      '41',
      '42',
      '43',
      '44',
      '45',
      '46',
      '47',
      '48',
    ],
    'gender': ['women', 'men', 'unisex', 'kids'],
  },
  'auto-rad': {
    'make': [
      'toyota',
      'hyundai',
      'kia',
      'mercedes',
      'nissan',
      'honda',
      'mitsubishi',
      'peugeot',
      'renault',
      'ford',
      'volkswagen',
      'suzuki',
      'mazda',
      'lexus',
      'bmw',
      'isuzu',
      'other',
      'yamaha',
      'haojue',
      'nanfang',
      'lifan',
      'sanya',
      'tvs',
      'bajaj',
    ],
    'model': null,
    'year': null,
    'mileage_km': null,
    'engine': null,
    'cc': null,
    'gearbox': ['manual', 'automatic'],
    'fuel': ['petrol', 'diesel', 'hybrid', 'electric'],
    'body': [
      'saloon',
      'suv',
      'hatchback',
      'pickup',
      'estate',
      'minivan',
      'van',
      'coupe',
    ],
    'customs': ['cleared', 'in_progress', 'not_cleared'],
    'papers': ['seller_name', 'transfer', 'none'],
    'origin': ['europe', 'usa', 'asia', 'local', 'new'],
    'use': ['personal', 'ex_taxi'],
    'equip_comfort': [
      'ac',
      'electric_windows',
      'central_locking',
      'keyless',
      'leather',
      'sunroof',
    ],
    'history': [
      'engine_never_opened',
      'original_gearbox',
      'no_accident',
      'first_owner_cm',
      'service_records',
    ],
  },
  'real-estate': {
    'property_type': [
      'room',
      'modern_room',
      'studio',
      'modern_studio',
      'apartment',
      'house',
      'villa',
      'duplex',
    ],
    'bedrooms': null,
    'advance_months': null,
    'deposit_months': null,
    'bathrooms': null,
    'area_m2': null,
    'furnished': ['furnished', 'unfurnished'],
    'lister': ['owner', 'agent', 'manager'],
    'agency_fee': ['none', 'one_month', 'other'],
    'electricity': ['own_meter', 'shared', 'prepaid'],
    'water': ['camwater', 'borehole', 'well'],
    'amenities': [
      'indoor_shower',
      'indoor_kitchen',
      'ceiling',
      'tiled',
      'air_con',
      'water_heater',
      'balcony',
      'wifi',
    ],
    'security': ['guard', 'gate', 'wall', 'cameras'],
    'land_title': ['title_deed', 'in_progress', 'global', 'none'],
    'land_use': ['residential', 'commercial', 'agricultural', 'industrial'],
    'subdivided': ['subdivided', 'not_subdivided'],
    'terrain': ['flat', 'sloped', 'lowland'],
    'access': ['tarred', 'dirt', 'footpath'],
    'nearby': ['water', 'power', 'road'],
  },
  'moebel': {
    'material': [
      'solid_wood',
      'mdf',
      'metal',
      'glass',
      'plastic',
      'rattan',
      'fabric',
      'leather',
      'other',
    ],
    'colour': [
      'black',
      'white',
      'grey',
      'silver',
      'gold',
      'blue',
      'red',
      'green',
      'pink',
      'purple',
      'wood',
      'other',
    ],
    'item': [
      'sofa',
      'bed',
      'mattress',
      'dining',
      'table',
      'chairs',
      'wardrobe',
      'tv_unit',
      'desk',
      'shelf',
      'kitchen_unit',
      'dressing_table',
      'other',
    ],
    'seats': null,
    'dimensions': null,
    'assembly': ['assembled', 'flat_pack', 'assembly_included'],
  },
  'jobs': {
    'contract': ['cdi', 'cdd', 'internship', 'freelance', 'daily', 'seasonal'],
    'schedule': ['full_time', 'part_time', 'shifts', 'weekends'],
    'languages': ['fr', 'en', 'bilingual'],
    'workplace': ['on_site', 'remote', 'hybrid'],
    'employer': ['company', 'household', 'agency'],
    'experience_years': null,
    'education': [
      'none',
      'cep',
      'bepc',
      'probatoire',
      'bac',
      'bts',
      'licence',
      'master',
    ],
    'benefits': [
      'cnps',
      'housing',
      'transport',
      'meals',
      'bonuses',
      'training',
    ],
  },
  'dienstleistungen': {
    'where': ['at_my_place', 'at_client', 'online'],
    'service_area': null,
    'experience_years': null,
    'availability': ['weekdays', 'weekends', 'evenings', 'emergencies'],
    'subjects': [
      'maths',
      'sciences',
      'french',
      'english',
      'other_languages',
      'computing',
      'music',
      'exam_prep',
    ],
    'levels': ['primary', 'secondary', 'university', 'adults'],
  },
};

/// Which group each example slug belongs to.
const _groupOf = {
  'elektronik': 'elektronik',
  'phones': 'elektronik',
  'computers': 'elektronik',
  'mode': 'mode',
  'womens-fashion': 'mode',
  'mens-fashion': 'mode',
  'shoes': 'mode',
  'auto-rad': 'auto-rad',
  'motorcycles': 'auto-rad',
  'real-estate': 'real-estate',
  'property-rent': 'real-estate',
  'land': 'real-estate',
  'moebel': 'moebel',
  'jobs': 'jobs',
  'dienstleistungen': 'dienstleistungen',
};

const _roots = [
  'agriculture',
  'auto-rad',
  'beaute-sante',
  'buecher-musik',
  'construction',
  'dienstleistungen',
  'elektronik',
  'familie',
  'food-drink',
  'haustiere',
  'jobs',
  'mode',
  'moebel',
  'real-estate',
  'sport',
  'verschenken',
];

void main() {
  const en = Locale('en');
  const fr = Locale('fr');
  final categories = [
    for (final r in _roots) Category(slug: r, label: r),
    const Category(slug: 'phones', label: 'Phones', parentSlug: 'elektronik'),
    const Category(slug: 'tv-audio', label: 'TV', parentSlug: 'elektronik'),
    const Category(slug: 'seeds', label: 'Seeds', parentSlug: 'agriculture'),
  ];

  test('every top-level category has its own example', () {
    for (final r in _roots) {
      expect(listingExamples.containsKey(r), isTrue, reason: r);
    }
  });

  test('a leaf with its own example uses it', () {
    final r = exampleFor(categories, 'phones', ListingGuide.empty, en);
    expect(r.matchedSlug, 'phones');
    expect(r.title, contains('iPhone'));
  });

  test('a leaf without one falls back to its group', () {
    final r = exampleFor(categories, 'tv-audio', ListingGuide.empty, en);
    expect(r.matchedSlug, 'elektronik');
  });

  test('an unknown slug gets the generic example', () {
    final r = exampleFor(categories, 'brand-new-thing', ListingGuide.empty, en);
    expect(r.matchedSlug, fallbackExampleSlug);
    expect(
      exampleFor(categories, null, ListingGuide.empty, en).matchedSlug,
      fallbackExampleSlug,
    );
  });

  test("the server's title pattern and shot list win over the local ones", () {
    final guide = ListingGuide.fromJson({
      'title_example_en': 'Server title',
      'title_example_fr': 'Titre serveur',
      'photo_tips': [
        {'en': 'Front', 'fr': 'Face'},
      ],
    });
    final r = exampleFor(categories, 'phones', guide, fr);
    expect(r.title, 'Titre serveur');
    expect(r.photoTips.single.fr, 'Face');
  });

  test('without a shot list anywhere, generic framing tips are used', () {
    final r = exampleFor(categories, 'seeds', ListingGuide.empty, en);
    expect(r.photoTips, genericPhotoTips);
  });

  test('both languages are written for every example', () {
    for (final e in listingExamples.entries) {
      final x = e.value;
      expect(x.titleEn.trim(), isNotEmpty, reason: e.key);
      expect(x.titleFr.trim(), isNotEmpty, reason: e.key);
      expect(x.descriptionEn.trim(), isNotEmpty, reason: e.key);
      expect(x.descriptionFr.trim(), isNotEmpty, reason: e.key);
    }
  });

  test('example answers use real template keys and option values', () {
    for (final e in listingExamples.entries) {
      if (e.value.attributes.isEmpty) continue;
      final group = _groupOf[e.key];
      expect(
        group,
        isNotNull,
        reason: '${e.key} has answers but no schema here',
      );
      final schema = _schemaByGroup[group]!;
      e.value.attributes.forEach((key, value) {
        expect(schema.containsKey(key), isTrue, reason: '${e.key}.$key');
        final options = schema[key];
        if (options == null) return;
        for (final v in value is List ? value : [value]) {
          expect(options, contains(v.toString()), reason: '${e.key}.$key=$v');
        }
      });
    }
  });

  test('the example reads as a listing the details widgets can draw', () {
    final r = exampleFor(categories, 'phones', ListingGuide.empty, en);
    final l = r.asListing('phones');
    expect(l.categorySlug, 'phones');
    expect(l.attributes['brand'], 'apple');
    expect(l.priceMode, 'fixed');
    final free = exampleFor(categories, 'verschenken', ListingGuide.empty, en);
    expect(free.asListing('verschenken').priceMode, 'free');
  });

  group('cover photos', () {
    test('every top-level category has its own bundled photo', () {
      for (final r in _roots) {
        expect(exampleCoverPhotos.containsKey(r), isTrue, reason: r);
      }
    });

    test('every listed photo exists on disk and is credited', () {
      for (final e in exampleCoverPhotos.entries) {
        expect(
          File(exampleCoverAsset(e.key)).existsSync(),
          isTrue,
          reason: e.key,
        );
        expect(e.value.photographer, isNotEmpty);
        expect(e.value.unsplashId, isNotEmpty);
      }
    });

    test('leaf, then group, then the generic photo', () {
      String? photo(String? slug) =>
          exampleFor(categories, slug, ListingGuide.empty, en).photoAsset;
      expect(photo('phones'), exampleCoverAsset('phones'));
      expect(photo('seeds'), exampleCoverAsset('agriculture'));
      expect(photo('brand-new-thing'), exampleCoverAsset(fallbackExampleSlug));
      expect(photo(null), exampleCoverAsset(fallbackExampleSlug));
    });
  });
}
