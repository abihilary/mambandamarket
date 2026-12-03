import 'dart:ui' show Locale;

import 'listing_guide.dart';
import 'models.dart';

/// A model listing for a category: what "good" looks like, shown only when
/// the seller asks for it ("Show me a good example") next to their draft.
///
/// The parts the server already knows come from the server. The title
/// pattern is `listing_guide.title_example_*` and the shot list is
/// `listing_guide.photo_tips` (migration 0066), and the details are rendered
/// through the category's real `attribute_schema`, so their labels and option
/// names are the ones the form and the item page use. An answer here whose
/// key the template does not have is simply not shown. What the server has
/// no column for (a full sample description, sample answers, a sample price)
/// lives in this file, keyed by category slug: a leaf first, then its group,
/// then a generic one.
class ListingExample {
  final String titleEn;
  final String titleFr;
  final String descriptionEn;
  final String descriptionFr;

  /// Sample answers keyed by `attribute_schema` keys.
  final Map<String, dynamic> attributes;

  /// A price as the example would show it, in whole FCFA. Null: no price
  /// (on request, or a job).
  final int? price;

  /// Photo framing, used only when the category's guide has no shot list.
  final List<GuideTip> photoTips;

  /// product | service | job: how the example's details are read.
  final String kind;

  /// The condition chip, for a product.
  final String? condition;

  /// fixed unless said: `free` for a giveaway, `on_request` with no price.
  final String? priceMode;

  const ListingExample({
    required this.titleEn,
    required this.titleFr,
    required this.descriptionEn,
    required this.descriptionFr,
    this.attributes = const {},
    this.price,
    this.photoTips = const [],
    this.kind = 'product',
    this.condition,
    this.priceMode,
  });

  String title(Locale l) => l.languageCode == 'fr' ? titleFr : titleEn;
  String description(Locale l) =>
      l.languageCode == 'fr' ? descriptionFr : descriptionEn;
}

/// The example a draft in [slug] is compared against, already merged with
/// what the server says about the category.
class ResolvedExample {
  final ListingExample example;

  /// The guide's title pattern when it has one, else the local one.
  final String title;
  final String description;

  /// The guide's shot list when it has one, else the local framing tips,
  /// else generic ones.
  final List<GuideTip> photoTips;

  /// The slug the local content was found under, for tests.
  final String matchedSlug;

  /// The bundled cover photo: the leaf's, else its group's, else the
  /// generic one.
  final String photoAsset;

  const ResolvedExample({
    required this.example,
    required this.title,
    required this.description,
    required this.photoTips,
    required this.matchedSlug,
    required this.photoAsset,
  });

  /// The example as a listing, so the item page's own details widgets can
  /// draw it exactly as they draw a real one.
  Listing asListing(String categorySlug) => Listing(
    id: 'example',
    sellerId: '',
    title: title,
    description: description,
    priceCents: example.price ?? 0,
    categorySlug: categorySlug,
    kind: example.kind,
    priceMode:
        example.priceMode ?? (example.price == null ? 'on_request' : 'fixed'),
    attributes: example.attributes,
    condition: example.condition,
  );
}

ResolvedExample exampleFor(
  List<Category> categories,
  String? slug,
  ListingGuide guide,
  Locale locale,
) {
  String? parent;
  for (final c in categories) {
    if (c.slug == slug) parent = c.parentSlug;
  }
  final matched = (slug != null && listingExamples.containsKey(slug))
      ? slug
      : (parent != null && listingExamples.containsKey(parent))
      ? parent
      : fallbackExampleSlug;
  final example = listingExamples[matched]!;
  final tips = guide.photoTips.isNotEmpty
      ? guide.photoTips
      : example.photoTips.isNotEmpty
      ? example.photoTips
      : genericPhotoTips;
  final photoSlug = [
    slug,
    parent,
  ].firstWhere((s) => exampleCoverPhotos.containsKey(s), orElse: () => null);
  return ResolvedExample(
    example: example,
    title: guide.titleExample(locale) ?? example.title(locale),
    description: example.description(locale),
    photoTips: tips,
    matchedSlug: matched,
    photoAsset: exampleCoverAsset(photoSlug ?? fallbackExampleSlug),
  );
}

String exampleCoverAsset(String slug) => 'assets/listing_examples/$slug.jpg';

/// Where a bundled cover photo came from.
class ExamplePhotoCredit {
  /// The photographer's Unsplash username (`unsplash.com/@<username>`).
  final String photographer;

  /// The photo's Unsplash id (`unsplash.com/photos/<id>`).
  final String unsplashId;

  const ExamplePhotoCredit(this.photographer, this.unsplashId);
}

/// The cover photo of each example, keyed by the slug its file is named
/// after (`assets/listing_examples/<slug>.jpg`). All are from Unsplash under
/// the Unsplash License (free to use commercially, no permission or
/// attribution required; credited here anyway), made square at 720 px so
/// they sit in the home feed's square card the way they were framed: cropped
/// around the subject, or padded with the photo's own background where the
/// item would not fit (the dress, the motorcycle).
/// They are clean, single-subject shots chosen to show the standard asked
/// for: one item, good light, an uncluttered background. A leaf with no
/// photo of its own (womens-fashion, property-rent, land) uses its group's.
const exampleCoverPhotos = <String, ExamplePhotoCredit>{
  'phones': ExamplePhotoCredit('2hmedia', 'sXVzE285xo0'),
  'computers': ExamplePhotoCredit('eroneko11', 'i5UV2HpITYA'),
  'elektronik': ExamplePhotoCredit('oscnord', 'Sd87V72cJEU'),
  'mode': ExamplePhotoCredit('hush52', '1vBexPeDD3o'),
  'mens-fashion': ExamplePhotoCredit('nimblemade', 'hMMXhKSZk7k'),
  'shoes': ExamplePhotoCredit('bfhall121', 'x5aavOm7PFc'),
  'auto-rad': ExamplePhotoCredit('bbestamis', 'DwNmXuRb1Tk'),
  'motorcycles': ExamplePhotoCredit('rahul_pabolu', 'M3_KSMoJrnE'),
  'real-estate': ExamplePhotoCredit('aquilionproperty', 'hrY-pZqFGyI'),
  'moebel': ExamplePhotoCredit('ambo_ampeng', 'KEGGJPKxcSc'),
  'jobs': ExamplePhotoCredit('silverkblack', 'xSdL0ze7Qqc'),
  'dienstleistungen': ExamplePhotoCredit('ronfel', '6c86TCPmNRQ'),
  'familie': ExamplePhotoCredit('kyaw_zay_ya', 'VwcQugHISd0'),
  'beaute-sante': ExamplePhotoCredit('jerrold01', 'lPt85WL3pQA'),
  'food-drink': ExamplePhotoCredit('ninjason', '5T3P1p2ZCcE'),
  'agriculture': ExamplePhotoCredit('supardisign', 'HE_MjmWh9eQ'),
  'construction': ExamplePhotoCredit('donguyenkhanhs', '0p70_HczZek'),
  'sport': ExamplePhotoCredit('alexlanting', '_AOL4_fDQ3M'),
  'haustiere': ExamplePhotoCredit('12photography', '5Dv4KBD54QA'),
  'buecher-musik': ExamplePhotoCredit('otutunaru', 'JMATuFkXeHU'),
  'verschenken': ExamplePhotoCredit('charlesdeluvio', 'e1Q-ZCzDuUQ'),
  fallbackExampleSlug: ExamplePhotoCredit('pawanksath', 'nq0g2tHBcXs'),
};

const fallbackExampleSlug = '_default';

/// Framing that works for nearly anything: one object, daylight, plain
/// background, filling the square.
const genericPhotoTips = [
  GuideTip(
    en: 'The whole item, square and centred, filling the frame',
    fr: "L'article entier, cadré au centre, qui remplit la photo",
  ),
  GuideTip(
    en: 'Daylight near a window, no flash',
    fr: 'Lumière du jour près d’une fenêtre, sans flash',
  ),
  GuideTip(
    en: 'A plain background: a wall, a sheet, a table',
    fr: 'Un fond uni : un mur, un drap, une table',
  ),
  GuideTip(
    en: 'Close-ups of labels, marks and any defect',
    fr: 'Gros plans sur les étiquettes, marques et défauts',
  ),
];

/// Local example content, keyed by category slug. Top-level groups are all
/// here so every leaf has at least its group's example; the leaves people
/// post in most have their own.
const Map<String, ListingExample> listingExamples = {
  // ── Electronics ───────────────────────────────────────────────────────────
  'elektronik': ListingExample(
    titleEn: 'Samsung 43" Smart TV · Full HD',
    titleFr: 'TV Samsung 43" Smart · Full HD',
    descriptionEn:
        'Bought in Douala in 2023, used in a living room, never repaired. '
        'Picture and sound perfect, remote included. Comes with its wall '
        'bracket. You can test it before paying.',
    descriptionFr:
        'Achetée à Douala en 2023, utilisée au salon, jamais réparée. Image '
        'et son parfaits, télécommande incluse. Livrée avec son support '
        'mural. Vous pouvez la tester avant de payer.',
    attributes: {'brand': 'Samsung', 'model': 'UA43T5300', 'colour': 'black'},
    price: 145000,
    condition: 'Used',
  ),
  'phones': ListingExample(
    titleEn: 'iPhone 13 Pro · 256 GB · Battery 88 %',
    titleFr: 'iPhone 13 Pro · 256 Go · Batterie 88 %',
    descriptionEn:
        'International version, unlocked for every network. Original '
        'screen, never opened, Face ID works. iCloud removed. Small mark on '
        'the frame (photo 4). Sold with box, cable and receipt.',
    descriptionFr:
        'Version internationale, débloquée tout réseau. Écran d’origine, '
        'jamais ouvert, Face ID fonctionne. iCloud retiré. Petite marque sur '
        'le contour (photo 4). Vendu avec boîte, câble et facture.',
    attributes: {
      'brand': 'apple',
      'model': 'iPhone 13 Pro',
      'storage_gb': '256',
      'battery_health': 88,
      'sim': 'sim_esim',
      'network': '5g',
      'unlocked': 'unlocked',
      'version': 'intl',
      'accounts_removed': true,
      'checks': [
        'original_screen',
        'never_repaired',
        'biometrics_ok',
        'cameras_ok',
      ],
      'in_box': ['box', 'cable', 'receipt'],
    },
    price: 320000,
    condition: 'Like New',
  ),
  'computers': ListingExample(
    titleEn: 'Lenovo ThinkPad T480 · Core i5 · 8 GB RAM · SSD 256 GB',
    titleFr: 'Lenovo ThinkPad T480 · Core i5 · 8 Go RAM · SSD 256 Go',
    descriptionEn:
        'Imported from Europe, used for office work. Battery holds about '
        '3 hours. Keyboard AZERTY, all keys work, no dead pixels. Windows 11 '
        'activated. Charger included.',
    descriptionFr:
        'Importé d’Europe, utilisé pour du bureau. La batterie tient environ '
        '3 heures. Clavier AZERTY, toutes les touches marchent, aucun pixel '
        'mort. Windows 11 activé. Chargeur inclus.',
    attributes: {
      'brand': 'lenovo',
      'model': 'ThinkPad T480',
      'form': 'laptop',
      'cpu': 'i5',
      'ram_gb': '8',
      'storage': 'ssd256',
      'screen_in': 14,
      'keyboard': 'azerty',
      'os': 'windows11',
      'battery': '1to3',
      'checks': ['keys_ok', 'screen_ok', 'hinges_ok', 'windows_activated'],
      'in_box': ['charger'],
    },
    price: 175000,
    condition: 'Used',
  ),
  // ── Fashion ───────────────────────────────────────────────────────────────
  'mode': ListingExample(
    titleEn: 'Wax print maxi dress · Size M · Handmade',
    titleFr: 'Robe longue en pagne wax · Taille M · Fait main',
    descriptionEn:
        'Sewn by a tailor in Bonamoussadi, worn once to a wedding. Chest '
        '92 cm, waist 74 cm, length 140 cm. Cotton wax, zip at the back. '
        'Colours as in daylight photos.',
    descriptionFr:
        'Cousue par une couturière à Bonamoussadi, portée une fois à un '
        'mariage. Poitrine 92 cm, taille 74 cm, longueur 140 cm. Wax coton, '
        'fermeture au dos. Couleurs comme sur les photos en plein jour.',
    attributes: {
      'brand': 'Atelier Mbeng',
      'colours': ['wax_print'],
      'origin': 'handmade',
      'garment': 'dress',
      'sizes': ['M'],
    },
    price: 15000,
    condition: 'Like New',
  ),
  'womens-fashion': ListingExample(
    titleEn: 'Wax print maxi dress · Size M · Handmade',
    titleFr: 'Robe longue en pagne wax · Taille M · Fait main',
    descriptionEn:
        'Sewn by a tailor in Bonamoussadi, worn once to a wedding. Chest '
        '92 cm, waist 74 cm, length 140 cm. Cotton wax, zip at the back.',
    descriptionFr:
        'Cousue par une couturière à Bonamoussadi, portée une fois à un '
        'mariage. Poitrine 92 cm, taille 74 cm, longueur 140 cm. Wax coton, '
        'fermeture au dos.',
    attributes: {
      'garment': 'dress',
      'sizes': ['M'],
      'colours': ['wax_print'],
      'origin': 'handmade',
    },
    price: 15000,
    condition: 'Like New',
  ),
  'mens-fashion': ListingExample(
    titleEn: 'Slim-fit linen shirt · Size L · White',
    titleFr: 'Chemise en lin coupe ajustée · Taille L · Blanche',
    descriptionEn:
        'New with tags, bought too small. Chest 112 cm, length 76 cm. Linen '
        'and cotton, breathable for the heat. Photos taken flat and worn.',
    descriptionFr:
        'Neuve avec étiquette, achetée trop petite. Poitrine 112 cm, '
        'longueur 76 cm. Lin et coton, respirante pour la chaleur. Photos à '
        'plat et portée.',
    attributes: {
      'garment': 'shirt',
      'sizes': ['L'],
      'colours': ['white'],
      'origin': 'new_shop',
    },
    price: 12000,
    condition: 'New',
  ),
  'shoes': ListingExample(
    titleEn: 'Nike Air Force 1 · EU 42 · White',
    titleFr: 'Nike Air Force 1 · Pointure 42 · Blanches',
    descriptionEn:
        'Worn about ten times, cleaned. Soles in good shape (photo 3), no '
        'yellowing. Fits true to size. Original box.',
    descriptionFr:
        'Portées une dizaine de fois, nettoyées. Semelles en bon état '
        '(photo 3), pas de jaunissement. Taille normalement. Boîte '
        'd’origine.',
    attributes: {
      'type': 'sneakers',
      'shoe_sizes_eu': ['42'],
      'gender': 'unisex',
      'brand': 'Nike',
      'colours': ['white'],
    },
    price: 25000,
    condition: 'Used',
  ),
  // ── Vehicles ──────────────────────────────────────────────────────────────
  'auto-rad': ListingExample(
    titleEn: 'Toyota Corolla 2012 · 145.000 km · Automatic',
    titleFr: 'Toyota Corolla 2012 · 145.000 km · Automatique',
    descriptionEn:
        'Arrived from Belgium in 2019, one owner here. Serviced every '
        '5.000 km, engine never opened, AC cold. Customs cleared, papers in '
        'my name. Viewing in Makepe, mechanic welcome.',
    descriptionFr:
        'Arrivée de Belgique en 2019, un seul propriétaire ici. Vidange tous '
        'les 5.000 km, moteur jamais ouvert, clim froide. Dédouanée, papiers '
        'à mon nom. Visite à Makepe, mécanicien bienvenu.',
    attributes: {
      'make': 'toyota',
      'model': 'Corolla',
      'year': 2012,
      'mileage_km': 145000,
      'gearbox': 'automatic',
      'fuel': 'petrol',
      'body': 'saloon',
      'customs': 'cleared',
      'papers': 'seller_name',
      'origin': 'europe',
      'equip_comfort': ['ac', 'electric_windows', 'central_locking'],
      'history': ['engine_never_opened', 'original_gearbox', 'no_accident'],
    },
    price: 4800000,
    condition: 'Used',
  ),
  'motorcycles': ListingExample(
    titleEn: 'Yamaha Crypton 2021 · 110 cc · 18.000 km',
    titleFr: 'Yamaha Crypton 2021 · 110 cc · 18.000 km',
    descriptionEn:
        'Personal use only, never a taxi. New tyres in March, starts first '
        'time. Customs cleared, papers in my name.',
    descriptionFr:
        'Usage personnel uniquement, jamais en moto-taxi. Pneus neufs en '
        'mars, démarre au quart de tour. Dédouanée, papiers à mon nom.',
    attributes: {
      'make': 'yamaha',
      'model': 'Crypton',
      'year': 2021,
      'cc': 110,
      'mileage_km': 18000,
      'customs': 'cleared',
      'papers': 'seller_name',
      'use': 'personal',
    },
    price: 650000,
    condition: 'Used',
  ),
  // ── Property ──────────────────────────────────────────────────────────────
  'real-estate': ListingExample(
    titleEn: 'Modern studio · Furnished · Bonamoussadi',
    titleFr: 'Studio moderne · Meublé · Bonamoussadi',
    descriptionEn:
        'Behind the Carrefour Bonamoussadi, 3 minutes from the main road. '
        'Tiled, ceiling, indoor kitchen and shower, own meter. Guard at '
        'night. Visits every evening after 5 pm.',
    descriptionFr:
        'Derrière le carrefour Bonamoussadi, à 3 minutes de la route '
        'principale. Carrelé, plafonné, cuisine et douche internes, compteur '
        'personnel. Gardien la nuit. Visites tous les soirs après 17 h.',
    attributes: {
      'property_type': 'modern_studio',
      'bedrooms': 1,
      'furnished': 'furnished',
      'lister': 'owner',
      'advance_months': 6,
      'deposit_months': 1,
      'agency_fee': 'none',
      'bathrooms': 1,
      'electricity': 'own_meter',
      'water': ['camwater'],
      'amenities': ['indoor_shower', 'indoor_kitchen', 'ceiling', 'tiled'],
      'security': ['guard', 'gate'],
    },
    price: 75000,
    kind: 'product',
  ),
  'property-rent': ListingExample(
    titleEn: 'Modern studio · Furnished · Bonamoussadi',
    titleFr: 'Studio moderne · Meublé · Bonamoussadi',
    descriptionEn:
        'Behind the Carrefour Bonamoussadi, 3 minutes from the main road. '
        'Tiled, ceiling, indoor kitchen and shower, own meter. Guard at '
        'night. Visits every evening after 5 pm.',
    descriptionFr:
        'Derrière le carrefour Bonamoussadi, à 3 minutes de la route '
        'principale. Carrelé, plafonné, cuisine et douche internes, compteur '
        'personnel. Gardien la nuit. Visites tous les soirs après 17 h.',
    attributes: {
      'property_type': 'modern_studio',
      'bedrooms': 1,
      'furnished': 'furnished',
      'lister': 'owner',
      'advance_months': 6,
      'deposit_months': 1,
      'agency_fee': 'none',
      'bathrooms': 1,
      'electricity': 'own_meter',
      'water': ['camwater'],
      'amenities': ['indoor_shower', 'indoor_kitchen', 'ceiling', 'tiled'],
      'security': ['guard', 'gate'],
    },
    price: 75000,
  ),
  'land': ListingExample(
    titleEn: '500 m² · Land title · Lendi',
    titleFr: '500 m² · Titre foncier · Lendi',
    descriptionEn:
        'Flat plot 800 m from the tarred road, water and power on the street. '
        'Individual land title, subdivided. Documents shown at the visit and '
        'checked at the land registry before payment.',
    descriptionFr:
        'Terrain plat à 800 m du goudron, eau et électricité dans la rue. '
        'Titre foncier individuel, loti. Documents présentés à la visite et '
        'vérifiés au cadastre avant paiement.',
    attributes: {
      'area_m2': 500,
      'land_title': 'title_deed',
      'land_use': 'residential',
      'lister': 'owner',
      'subdivided': 'subdivided',
      'terrain': 'flat',
      'access': 'dirt',
      'nearby': ['water', 'power', 'road'],
    },
    price: 12500000,
  ),
  // ── Home ──────────────────────────────────────────────────────────────────
  'moebel': ListingExample(
    titleEn: '3-seater sofa · Grey fabric · 210 cm',
    titleFr: 'Canapé 3 places · Tissu gris · 210 cm',
    descriptionEn:
        'Two years old, no stains or tears, cushions still firm. 210 × 90 cm, '
        'fits through a standard door. Pick-up in Bastos, I can help find a '
        'carrier.',
    descriptionFr:
        'Deux ans, ni tache ni déchirure, coussins encore fermes. '
        '210 × 90 cm, passe par une porte standard. À retirer à Bastos, je '
        'peux aider à trouver un transporteur.',
    attributes: {
      'material': 'fabric',
      'colour': 'grey',
      'item': 'sofa',
      'seats': 3,
      'dimensions': '210 × 90 × 85 cm',
      'assembly': 'assembled',
    },
    price: 180000,
    condition: 'Used',
  ),
  // ── Jobs ──────────────────────────────────────────────────────────────────
  'jobs': ListingExample(
    titleEn: 'Sales assistant · Full time · Akwa',
    titleFr: 'Vendeuse / vendeur · Temps plein · Akwa',
    descriptionEn:
        'Phone accessories shop in Akwa is hiring. Monday to Saturday, '
        '8 am – 6 pm. You welcome customers, keep the stock and the till. '
        'Salary 70.000 FCFA plus a monthly bonus. Send a short message with '
        'your experience.',
    descriptionFr:
        'Boutique d’accessoires téléphone à Akwa recrute. Lundi au samedi, '
        '8 h – 18 h. Accueil clients, gestion du stock et de la caisse. '
        'Salaire 70.000 FCFA plus prime mensuelle. Envoyez un court message '
        'avec votre expérience.',
    attributes: {
      'contract': 'cdi',
      'schedule': 'full_time',
      'languages': 'bilingual',
      'workplace': 'on_site',
      'employer': 'company',
      'experience_years': 1,
      'education': 'bac',
      'benefits': ['cnps', 'transport', 'bonuses'],
    },
    price: 70000,
    kind: 'job',
  ),
  // ── Services ──────────────────────────────────────────────────────────────
  'dienstleistungen': ListingExample(
    titleEn: 'Maths & physics tutoring · Secondary · At your home',
    titleFr: 'Cours de maths et physique · Secondaire · À domicile',
    descriptionEn:
        'Engineering graduate, 6 years of tutoring for BEPC, Probatoire and '
        'Bac. First lesson free to see if it suits. Evenings and weekends in '
        'Yaoundé centre.',
    descriptionFr:
        'Ingénieur diplômé, 6 ans de répétitions pour le BEPC, le Probatoire '
        'et le Bac. Premier cours offert pour voir si cela convient. Soirs '
        'et week-ends à Yaoundé centre.',
    attributes: {
      'where': ['at_client', 'online'],
      'service_area': 'Yaoundé centre',
      'availability': ['evenings', 'weekends'],
      'experience_years': 6,
      'subjects': ['maths', 'sciences', 'exam_prep'],
      'levels': ['secondary'],
    },
    price: 5000,
    kind: 'service',
  ),
  // ── Groups without a template yet ─────────────────────────────────────────
  'familie': ListingExample(
    titleEn: 'Chicco baby stroller · Foldable · Up to 15 kg',
    titleFr: 'Poussette Chicco · Pliable · Jusqu’à 15 kg',
    descriptionEn:
        'Used for one child, washed. Folds in one hand, brakes and harness '
        'work, rain cover included.',
    descriptionFr:
        'Utilisée pour un enfant, lavée. Se plie d’une main, freins et '
        'harnais fonctionnent, habillage pluie inclus.',
    price: 45000,
    condition: 'Used',
  ),
  'beaute-sante': ListingExample(
    titleEn: 'Straight lace front wig · 16 inches · Human hair',
    titleFr: 'Perruque lisse lace front · 16 pouces · Cheveux naturels',
    descriptionEn:
        '100 % human hair, lace front, worn twice and washed. Adjustable '
        'straps. Photos in daylight, no filter.',
    descriptionFr:
        '100 % cheveux naturels, lace front, portée deux fois et lavée. '
        'Sangles ajustables. Photos à la lumière du jour, sans filtre.',
    price: 60000,
    condition: 'Like New',
  ),
  'food-drink': ListingExample(
    titleEn: 'Fresh plantains · Bunch of 30 · Daily delivery',
    titleFr: 'Plantains frais · Régime de 30 · Livraison chaque jour',
    descriptionEn:
        'Harvested this week in Penja. Ripe or green on request. Delivery in '
        'Douala the same day for orders before noon.',
    descriptionFr:
        'Récoltés cette semaine à Penja. Mûrs ou verts sur demande. '
        'Livraison à Douala le jour même pour toute commande avant midi.',
    price: 6000,
    condition: 'New',
  ),
  'agriculture': ListingExample(
    titleEn: 'Maize seed · 25 kg bag · Certified',
    titleFr: 'Semence de maïs · Sac de 25 kg · Certifiée',
    descriptionEn:
        'Certified hybrid seed, this season. Germination over 90 %. Advice '
        'on spacing and fertiliser included.',
    descriptionFr:
        'Semence hybride certifiée, de cette saison. Germination plus de '
        '90 %. Conseils d’espacement et d’engrais inclus.',
    price: 30000,
    condition: 'New',
  ),
  'construction': ListingExample(
    titleEn: 'Dangote cement 42.5 · 50 kg bag · Delivered',
    titleFr: 'Ciment Dangote 42.5 · Sac de 50 kg · Livré',
    descriptionEn:
        'Fresh stock, stored dry. Price per bag; better price from 20 bags. '
        'Delivery on site in Douala.',
    descriptionFr:
        'Stock frais, stocké au sec. Prix au sac ; meilleur prix à partir de '
        '20 sacs. Livraison sur chantier à Douala.',
    price: 5200,
    condition: 'New',
  ),
  'sport': ListingExample(
    titleEn: 'Adidas football boots · EU 43 · Firm ground',
    titleFr: 'Crampons Adidas · Pointure 43 · Terrain sec',
    descriptionEn:
        'Worn half a season, studs intact, no tears. Cleaned before the '
        'photos.',
    descriptionFr:
        'Portés une demi-saison, crampons intacts, pas de déchirure. '
        'Nettoyés avant les photos.',
    price: 20000,
    condition: 'Used',
  ),
  'haustiere': ListingExample(
    titleEn: 'German shepherd puppies · 10 weeks · Vaccinated',
    titleFr: 'Chiots berger allemand · 10 semaines · Vaccinés',
    descriptionEn:
        'Born at home, both parents visible. First vaccines and deworming '
        'done, booklet given. Visit before you decide.',
    descriptionFr:
        'Nés à la maison, les deux parents visibles. Premiers vaccins et '
        'vermifuge faits, carnet remis. Visite avant de décider.',
    price: 80000,
  ),
  'buecher-musik': ListingExample(
    titleEn: 'Terminale C maths textbook · CIAM · 2024 edition',
    titleFr: 'Livre de maths Terminale C · CIAM · Édition 2024',
    descriptionEn:
        'Programme in force, no writing inside, cover slightly worn (photo 2).',
    descriptionFr:
        'Programme en vigueur, aucune écriture à l’intérieur, couverture un '
        'peu usée (photo 2).',
    price: 6000,
    condition: 'Used',
  ),
  'verschenken': ListingExample(
    titleEn: 'Free: wooden baby cot · To collect in Logpom',
    titleFr: 'À donner : lit bébé en bois · À retirer à Logpom',
    descriptionEn: 'Solid, no mattress. Free to whoever collects it this week.',
    descriptionFr:
        'Solide, sans matelas. Gratuit pour qui vient le chercher cette '
        'semaine.',
    condition: 'Used',
    priceMode: 'free',
  ),
  fallbackExampleSlug: ListingExample(
    titleEn: 'What it is · Brand and model · Key detail',
    titleFr: 'Ce que c’est · Marque et modèle · Détail clé',
    descriptionEn:
        'When and where you bought it, how it was used, what works and what '
        'does not. Point to the photo of any defect. Say what comes with it '
        'and where it can be seen.',
    descriptionFr:
        'Quand et où vous l’avez acheté, comment il a servi, ce qui marche et '
        'ce qui ne marche pas. Montrez la photo de tout défaut. Dites ce qui '
        'est fourni et où on peut le voir.',
    price: 25000,
    condition: 'Used',
  ),
};
