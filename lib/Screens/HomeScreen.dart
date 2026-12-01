import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb, listEquals;
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// Components
import '../Components/CategoryItem.dart';
import '../Components/ItemCard.dart';
import '../Components/ItemDetailScreen.dart';
import '../Components/listing_photo.dart';
import '../navigation.dart';
import '../Components/saved_note.dart';

// Backend
import '../api/api_client.dart';
import '../api/notification_repository.dart';
import 'NotificationsScreen.dart';
import '../api/auth_service.dart';
import '../api/models.dart';
import '../api/repositories.dart';
import '../l10n/l10n.dart';
import '../Components/home_board.dart';
import '../Components/shipping_button.dart';
import '../Components/trending_rail.dart';
import '../Components/featured_rail.dart';
import '../api/board_media_cache.dart';
import '../api/board_repository.dart';
import '../api/trending_repository.dart';
import '../api/location_service.dart';
import '../Components/category_icons.dart';
import '../Components/category_picker.dart';
import '../Components/glass_surface.dart';
import 'SearchScreen.dart';
import '../theme/app_tokens.dart';
import '../Components/home_announcement.dart';
import '../Components/require_account.dart';
import '../theme/breakpoints.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final _repo = ListingsRepository.instance;
  final _favorites = FavoritesRepository.instance;

  List<Category> _categories = [];
  String? _selectedSlug; // null == "For You"

  /// Anchor for the gallery's "See all". The rail shows the first eight of
  /// exactly the same list the grid below shows in full, so "all of them" is a
  /// place on this page rather than another screen.
  final GlobalKey _recommendedKey = GlobalKey();

  List<Listing> _listings = [];
  bool _isLoading = true;
  /// The failure itself, not its text: build() words it per kind (and in the
  /// current language), since the fetch runs from initState before
  /// localizations are ready.
  Object? _error;

  /// Saved-first: the grid paints from the device and the network then
  /// revalidates it (usually a 304). [_seq] lets only the latest load land;
  /// [_stamp] identifies what is painted (null: nothing yet), so an answer
  /// with the same content does not rebuild forty cards; [_savedReason] is
  /// why the grid is a saved copy, or null when the server confirmed it.
  int _seq = 0;
  String? _stamp;
  SavedReason? _savedReason;

  /// A changed feed that arrived while the person was reading further down.
  /// Swapping it in there would move the cards under their thumb, so it waits
  /// until they are back near the top (or pull).
  Fetched<List<Listing>>? _pending;

  /// Catalogue changes come in bursts (publish, then photos): one reload.
  Timer? _revisionDebounce;

  /// Whether the feed is being asked to annotate distances.
  ///
  /// Off until the buyer presses the pin, and it stays off if they decline the
  /// permission — there is no version of this where the app decides on its own
  /// that it would like to know where somebody is.
  bool _nearMe = false;
  bool _locating = false;

  /// The feed's own controller, so the floating search bar can watch it.
  final ScrollController _scroll = ScrollController();

  /// Whether the compact search bar is showing.
  ///
  /// The real search field is the one in the header; this is the same button
  /// again, kept within reach once the header has scrolled away. Two thresholds
  /// rather than one: a single boundary makes the bar flicker in and out while
  /// a finger rests near it, since every pixel of overscroll crosses it.
  bool _searchPinned = false;
  static const double _pinAt = 132;
  static const double _unpinAt = 104;

  /// Whether the back-to-top button shows. On after about a screen and a half
  /// of scrolling, off a little earlier on the way back, so it does not
  /// flicker at the threshold.
  bool _showTop = false;

  @override
  void initState() {
    super.initState();
    // The tabs live in an IndexedStack: this screen is built once at launch
    // and then never rebuilt on its own. Without this, a seller published an
    // item and came back to a feed frozen at app start, with their own
    // listing missing from it.
    _repo.revision.addListener(_onCatalogueChanged);
    _scroll.addListener(_onScroll);
    requestedCategory.addListener(_applyRequestedCategory);
    // What this device saved last time paints at once; the loads below
    // revalidate it behind the first frame.
    _categories = _repo.savedCategories()?.value ?? _categories;
    final saved = _savedFeed();
    if (saved != null) {
      _listings = saved.value;
      _stamp = saved.stamp;
      _isLoading = false;
    }
    _loadCategories();
    _loadListings();
    _loadBoards();
    _loadTrending();
    FeaturedRail.load();
    AuthService.instance.me.addListener(_onMeChanged);
  }

  @override
  void dispose() {
    requestedCategory.removeListener(_applyRequestedCategory);
    _repo.revision.removeListener(_onCatalogueChanged);
    AuthService.instance.me.removeListener(_onMeChanged);
    _revisionDebounce?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _onMeChanged() {
    if (mounted) setState(() {});
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final offset = _scroll.position.pixels;
    final pinned = _searchPinned ? offset > _unpinAt : offset > _pinAt;
    // Only ever one setState per crossing: this runs on every frame of every
    // scroll, and rebuilding the whole feed each time would cost more than the
    // bar is worth.
    if (pinned != _searchPinned) setState(() => _searchPinned = pinned);
    final screen = _scroll.position.viewportDimension;
    final showTop = _showTop ? offset > screen * 1.2 : offset > screen * 1.5;
    if (showTop != _showTop) setState(() => _showTop = showTop);
    // Back near the top: the held feed can go in without moving anything the
    // person is looking at.
    final pending = _pending;
    if (pending != null && offset < 200) {
      _pending = null;
      if (pending.isCurrent) _apply(pending);
    }
  }

  Future<void> _loadCategories() async {
    try {
      final cats = await _repo.categories();
      if (mounted) setState(() => _categories = cats);
    } catch (_) {
      // Non-fatal: the feed still works with just "For You".
    }
    // A category link that arrived before the list did, applied now — or
    // dropped, if this list does not have it.
    _applyRequestedCategory(loaded: true);
  }

  /// A /c/<slug> link from the website (see navigation.dart).
  void _applyRequestedCategory({bool loaded = false}) {
    final slug = requestedCategory.value;
    if (slug == null || !mounted) return;
    if (_categories.any((c) => c.slug == slug)) {
      requestedCategory.value = null;
      if (_selectedSlug != slug) _onCategorySlug(slug);
      if (_scroll.hasClients) _scroll.jumpTo(0);
    } else if (loaded) {
      requestedCategory.value = null;
    }
  }

  /// The saved copy of the feed as it is currently set up (category, near
  /// me), or null. Asks for exactly what [_loadListings] asks for, so the two
  /// meet at the same saved address.
  Saved<List<Listing>>? _savedFeed() {
    final origin = _nearMe ? LocationService.instance.cached : null;
    return _repo.savedBrowse(
      categorySlug: _selectedSlug,
      lat: origin?.lat,
      lng: origin?.lng,
      sort: origin != null ? 'distance' : 'recent',
      limit: 40,
    );
  }

  /// The feed's set-up changed: show that feed's saved copy at once (or the
  /// spinner when there is none). Call inside setState, then [_loadListings].
  void _swapToSavedFeed() {
    final saved = _savedFeed();
    _pending = null;
    _listings = saved?.value ?? [];
    _stamp = saved?.stamp;
    _savedReason = null;
    _error = null;
    _isLoading = saved == null;
  }

  void _apply(Fetched<List<Listing>> r) {
    _pending = null;
    setState(() {
      _listings = r.value;
      _stamp = r.stamp;
      _savedReason = r.savedReason;
      _isLoading = false;
      _error = null;
    });
  }

  /// A background answer that would rearrange the top of the feed while the
  /// person is reading well below it.
  bool _shouldHold(List<Listing> next) {
    if (!_scroll.hasClients || _scroll.offset <= 600) return false;
    final painted = [for (final l in _listings.take(6)) l.id];
    final incoming = [for (final l in next.take(6)) l.id];
    return !listEquals(painted, incoming);
  }

  /// [userAsked]: a pull or a tap on the home tab. Those always apply what
  /// comes back and say why when it fails; a background load stays quiet and
  /// keeps whatever is on screen.
  Future<void> _loadListings({bool userAsked = false}) async {
    final seq = ++_seq;
    // Something on screen already (saved or fresh): it stays there while the
    // network answers. The spinner is only for an empty screen.
    final painted = _stamp != null;
    if (!painted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }
    // Read synchronously. This is the whole reason the service caches: an
    // `await` on a platform call here would put a plugin round trip in front of
    // every feed load, including for the people who have refused location and
    // would wait only to arrive at exactly the request they get today.
    final origin = _nearMe ? LocationService.instance.cached : null;
    try {
      final r = await _repo.fetchBrowse(
        categorySlug: _selectedSlug,
        // No radius: the RPC skips its st_dwithin guard when radius is null, so
        // this annotates every listing with a distance and hides none. With a
        // radius it would empty the feed, since almost no listing carries a
        // coordinate yet. Sorting is by distance with nulls last, so listings
        // that do not know where they are keep their place rather than vanish.
        lat: origin?.lat,
        lng: origin?.lng,
        sort: origin != null ? 'distance' : 'recent',
        limit: 40,
      );
      if (!mounted || seq != _seq || !r.isCurrent) return;
      if (painted && !userAsked && r.stamp != _stamp && _shouldHold(r.value)) {
        // Held, not dropped: it goes in on the way back to the top. Only the
        // note follows the answer now, since it describes the connection.
        _pending = r;
        if (r.savedReason != _savedReason) {
          setState(() => _savedReason = r.savedReason);
        }
        return;
      }
      _pending = null;
      if (!painted || r.stamp != _stamp || r.savedReason != _savedReason) {
        _apply(r);
      }
    } catch (e, st) {
      // Not only network failures land here: a reply the app cannot read
      // does too, and used to be reported as "check your connection".
      if (e is! ApiException) debugPrint('Home feed failed: $e\n$st');
      if (!mounted || seq != _seq) return;
      if (painted) {
        // The grid stays. The note says why it may be out of date; a pull
        // also says what went wrong.
        final reason = e is ApiException ? e.savedReason : null;
        if (reason != null) setState(() => _savedReason = reason);
        if (userAsked) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(_errorText(e))));
        }
      } else {
        setState(() {
          _error = e;
          _isLoading = false;
        });
      }
    }
  }

  String _errorText(Object e) {
    final l10n = context.l10n;
    if (e is! ApiException) return l10n.errorUnexpected;
    if (e.isNetwork) return l10n.connectionError;
    if (e.isTimeout) return l10n.errorTimeout;
    if (e.isBadResponse) return l10n.errorBadResponse;
    return e.message;
  }

  String _errorRef(Object e) => e is ApiException ? e.reference : 'app';

  /// Turn distances on, asking for permission the first time.
  ///
  /// Awaiting the platform is fine here — this runs from a press, and the
  /// button shows a spinner while it waits. Every refusal is an ordinary
  /// answer: say what happened, leave the chip off, change nothing else.
  Future<void> _toggleNearMe() async {
    if (_nearMe) {
      setState(() {
        _nearMe = false;
        _swapToSavedFeed();
      });
      _loadListings();
      return;
    }

    setState(() => _locating = true);
    final outcome = await LocationService.instance.refresh();
    if (!mounted) return;
    setState(() => _locating = false);

    final l10n = context.l10n;
    // A failed refresh with a position already on disk is still usable: the
    // city has not moved since yesterday.
    final usable = outcome == LocationOutcome.ok ||
        (outcome == LocationOutcome.unavailable &&
            LocationService.instance.cached != null);
    if (usable) {
      setState(() {
        _nearMe = true;
        _swapToSavedFeed();
      });
      _loadListings();
      return;
    }

    final message = switch (outcome) {
      LocationOutcome.servicesOff => l10n.locationServicesOff,
      LocationOutcome.deniedForever => kIsWeb ? l10n.locationDeniedWeb : l10n.locationDeniedForever,
      LocationOutcome.denied => l10n.locationDenied,
      _ => l10n.locationUnavailable,
    };
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  /// Search is a place, not a filter on this screen.
  ///
  /// Typing here used to narrow the feed in situ: the same grid quietly became
  /// fewer items, and everything the API can search on — price, condition,
  /// ordering, distance — had nowhere to live. Whatever category is showing
  /// travels with the user, so opening search from inside "Food & drink"
  /// starts there rather than throwing the choice away.
  Future<void> _openSearch() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchScreen(initialCategorySlug: _selectedSlug),
      ),
    );
  }

  /// Refresh the board, then let the media cache drop anything it no longer
  /// refers to. Never throws — see BoardRepository.
  /// The trending row, for whatever category the feed is showing.
  ///
  /// Never throws — see TrendingRepository. No setState either: the row listens
  /// for itself, so refreshing it does not rebuild forty grid cells.
  Future<void> _loadTrending() {
    // "Near you" needs an origin, and the feed already has one whenever the
    // person has shared a location. The rail never asks for one itself.
    final here = LocationService.instance.cached;
    TrendingRepository.instance.origin = here == null ? null : (here.lat, here.lng);
    return TrendingRepository.instance.load(categorySlug: _selectedSlug);
  }

  Future<void> _refreshAll() async {
    await Future.wait([
      _loadListings(userAsked: true),
      // The feed's own failure is reported above; a favourites failure here
      // has nothing to add and would only escape the pull.
      _favorites.refresh().catchError((_) {}),
      _loadBoards(),
      _loadTrending(),
      FeaturedRail.load(),
      if (AuthService.instance.session != null)
        NotificationRepository.instance.refreshHomeCard(),
    ]);
  }

  /// The back-to-top button. Glides when the top is close; from forty cards
  /// down it jumps most of the way first, so the trip takes the same short
  /// moment from anywhere instead of seconds of scrolling past everything.
  Future<void> _scrollToTop() async {
    if (!_scroll.hasClients) return;
    final screen = _scroll.position.viewportDimension;
    if (_scroll.offset > screen * 3) _scroll.jumpTo(screen * 1.5);
    await _scroll.animateTo(0,
        duration: const Duration(milliseconds: 400), curve: Curves.easeOutCubic);
  }

  /// The home tab tapped while already on home: back to the top, and fresh.
  /// What a person means by pressing the button they are already on.
  Future<void> scrollToTopAndRefresh() async {
    if (_scroll.hasClients && _scroll.offset > 0) {
      await _scroll.animateTo(0, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    }
    if (!mounted) return;
    await _refreshAll();
  }

  Future<void> _loadBoards() async {
    await BoardRepository.instance.loadAll();
    // Against every board at once: reconciling one at a time would have each
    // delete the other's cached video.
    await BoardMediaCache.instance.reconcileAll(BoardRepository.instance.live);
  }

  /// This device changed the catalogue. Its own writes have already dropped
  /// the saved feeds they affect, so the reload is a fresh read, not a 304.
  void _onCatalogueChanged() {
    _revisionDebounce?.cancel();
    _revisionDebounce = Timer(const Duration(milliseconds: 400), () {
      if (mounted) _loadListings();
    });
  }

  /// The categories the bar offers: top-level groups only.
  ///
  /// Every leaf in the bar would be eighty-eight tiles of horizontal scrolling
  /// to reach "Zu verschenken". Browsing a root sweeps everything filed
  /// underneath it (see migration 0031), so the roots are a complete way in.
  List<Category> get _barCategories =>
      _categories.where((c) => c.isRoot).toList();

  /// A `category` link on the board filters the feed, exactly as tapping the
  /// category bar does.
  ///
  /// Sets the slug directly rather than going through a bar index: a board can
  /// link to a leaf, and leaves are deliberately not in the bar.
  void _onCategorySlug(String slug) {
    if (!_categories.any((c) => c.slug == slug)) return; // since removed
    setState(() {
      _selectedSlug = slug;
      _swapToSavedFeed();
    });
    _loadListings();
    _loadTrending();
  }

  void _onCategoryTapped(int index) {
    final bar = _barCategories;
    // The last chip is "More", not a category: the strip shows the sixteen
    // groups, and everything below them lives in the picker.
    if (index == bar.length + 1) {
      _openCategoryPicker();
      return;
    }
    setState(() {
      // Index 0 is the synthetic "For You" entry.
      _selectedSlug = index == 0 ? null : bar[index - 1].slug;
      _swapToSavedFeed();
    });
    _loadListings();
    _loadTrending();
  }

  /// The full tree, reusing the sheet the publish form already uses.
  Future<void> _openCategoryPicker() async {
    if (_categories.isEmpty) return;
    final picked = await showCategoryPicker(
      context,
      categories: _categories,
      selectedSlug: _selectedSlug,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selectedSlug = picked;
      _swapToSavedFeed();
    });
    _loadListings();
    _loadTrending();
  }

  void _openItemDetail(Listing listing) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ItemDetailScreen(
          title: listing.title,
          price: listing.displayPrice,
          imageUrl: listing.primaryImageUrl,
          images: listing.imageUrls,
          // Needed for related items, favouriting and messaging the seller.
          listingId: listing.id,
          listing: listing,
        ),
      ),
    );
  }

  Future<void> _toggleFavorite(Listing listing) async {
    final l10n = context.l10n;
    if (!await requireAccount(context, l10n.favoriteSignInRequired)) return;
    try {
      await _favorites.toggle(listing.id);
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.isUnauthorized
              ? l10n.favoriteSignInRequired
              : l10n.favoriteUpdateFailed),
        ),
      );
    }
  }

  /// "Good morning Hilary" — greeting by local hour, name when we have one.
  ///
  /// The name is appended rather than interpolated into each phrase so the
  /// greeting still reads correctly in the moment before /me resolves, and for
  /// an account that never set a display name.
  String _greeting(BuildContext context, Me? me) {
    final l10n = context.l10n;
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? l10n.homeGreetingMorning
        : hour < 18
            ? l10n.homeGreetingAfternoon
            : l10n.homeGreetingEvening;
    if (AuthService.instance.session == null) return l10n.guestWelcome;
    final name = me?.profile?.displayName?.trim() ?? '';
    final first = name.isEmpty ? '' : name.split(' ').first;
    return first.isEmpty ? '$greeting 👋' : '$greeting $first 👋';
  }

  void _seeAll() {
    final ctx = _recommendedKey.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }

  String _selectedLabel(BuildContext context) {
    if (_selectedSlug == null) return context.l10n.forYou;
    return _categories
        .firstWhere(
          (c) => c.slug == _selectedSlug,
      orElse: () => Category(slug: _selectedSlug!, label: _selectedSlug!),
    )
        .displayLabel(Localizations.localeOf(context));
  }

  List<CategoryItem> _categoryItems(BuildContext context) {
    // When a leaf is filtering the feed — reached from a board link — light up
    // the group it belongs to, so the bar is not left showing no selection at
    // all while the header names a category.
    final selected = _selectedSlug;
    final selectedRoot = selected == null
        ? null
        : _categories
            .where((c) => c.slug == selected)
            .map((c) => c.parentSlug ?? c.slug)
            .firstOrNull;

    return [
      CategoryItem(
        label: context.l10n.forYou,
        icon: Icons.thumb_up_alt_outlined,
        isSelected: selected == null,
      ),
      ..._barCategories.map(
        (c) => CategoryItem(
          label: c.displayLabel(Localizations.localeOf(context)),
          icon: categoryIcon(c),
          isSelected: c.slug == selectedRoot,
        ),
      ),
      // Never "selected" — it opens the picker rather than filtering. Hidden
      // until the categories arrive, since the sheet it opens is built from
      // them and would come up empty.
      if (_categories.isNotEmpty)
        CategoryItem(
          label: context.l10n.homeMoreCategories,
          icon: Icons.more_horiz,
          isSelected: false,
        ),
    ];
  }

  List<Widget> _framed(BuildContext context, List<Widget> slivers) {
    final insets = frameInsets(context);
    if (insets.horizontal == 0) return slivers;
    return [
      for (final s in slivers) SliverPadding(padding: insets, sliver: s),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final gallery = _listings.take(8).toList();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        // Not at the bottom. With extendBody on the shell, Scaffold grows the
        // body's MediaQuery bottom padding by the height of the tab bar so
        // that a SafeArea can avoid it — which is the opposite of what is
        // wanted here. The feed is supposed to run underneath the glass; its
        // last sliver already carries 96px of clearance.
        bottom: false,
        child: Stack(
          children: [
            RefreshIndicator(
              onRefresh: _refreshAll,
              child: CustomScrollView(
                controller: _scroll,
                // Every sliver is centred in a 1280 column on a desktop. The
                // scroll view itself stays full width, so the wheel scrolls the
                // feed wherever the pointer is, gutters included.
                slivers: _framed(context, [
                  // Greeting. The deck opens on the person rather than on the
                  // search field, which is what makes the feed read as "yours".
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ValueListenableBuilder<Me?>(
                              valueListenable: AuthService.instance.me,
                              builder: (context, me, _) => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _greeting(context, me),
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    context.l10n.homeGreetingSubtitle,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // The inbox. Chat has the tab badge; this is
                          // everything else the platform says to a person.
                          if (AuthService.instance.session != null)
                          ValueListenableBuilder<int>(
                            valueListenable: NotificationRepository.instance.unread,
                            builder: (context, unread, _) => IconButton(
                              tooltip: context.l10n.notificationsTitle,
                              onPressed: () => Navigator.of(context, rootNavigator: true).push(
                                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                              ),
                              icon: Badge.count(
                                count: unread,
                                isLabelVisible: unread > 0,
                                child: const Icon(Icons.notifications_none_outlined),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // The way into search, and the way to say "near me".
                  //
                  // The field is a button rather than an input: search is its own
                  // screen now, with recents, filters, ordering and pages beyond
                  // the first, none of which fits under a feed.
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 12.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: _openSearch,
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                height: 48,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(8),
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.search_rounded,
                                        color: scheme.primary, size: 22),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        context.l10n.homeSearchHint,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: scheme.onSurfaceVariant
                                              .withAlpha(180),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Where the notification bell used to be — that one was
                          // `onPressed: () {}`, a brightly filled button wired to
                          // nothing. This one does something.
                          const SizedBox(width: 10),
                          _NearMeButton(
                            active: _nearMe,
                            busy: _locating,
                            onPressed: _locating ? null : _toggleNearMe,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // The grid below is what this device saved, and why it could
                  // not be refreshed. Nothing at all when the server answered.
                  SliverToBoxAdapter(child: SavedNote(reason: _savedReason)),

                  SliverToBoxAdapter(
                    child: CategoryBar(
                      categories: _categoryItems(context),
                      onSelectCategory: _onCategoryTapped,
                    ),
                  ),

                  // An announcement Mambanda floated on Home, if there is one.
                  const SliverToBoxAdapter(child: HomeAnnouncementCard()),

                  // Was a hardcoded picsum.photos placeholder — a random stock
                  // photo shown to every user since this screen was written. It is
                  // now whatever an admin published, and nothing at all when they
                  // have published nothing.
                  SliverToBoxAdapter(
                    child: HomeBoard(onCategory: _onCategorySlug),
                  ),

                  // The promotional section, and the trending row under it.
                  // Both sit here rather than after the block below because the
                  // loading, error and empty branches are SliverFillRemaining —
                  // anything after them is pushed under the fold in exactly the
                  // three states where the feed has least to show.
                  SliverToBoxAdapter(
                    child: HomeBoard(
                      slug: BoardRepository.promoSlug,
                      onCategory: _onCategorySlug,
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: TrendingRail(
                      onOpen: _openItemDetail,
                      onCategory: _onCategorySlug,
                      categorySlug: _selectedSlug,
                      // Messaging the seller is how a price is actually
                      // negotiated here; there is no offers feature to send
                      // somebody to.
                      onMessage: _openItemDetail,
                    ),
                  ),

                  // Paid Home features (coins). Nothing when there are none.
                  SliverToBoxAdapter(
                    child: FeaturedRail(
                      onOpen: _openItemDetail,
                      categories: _categories,
                    ),
                  ),

                  if (_isLoading)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (_error != null)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.cloud_off,
                                  size: 48, color: scheme.onSurfaceVariant),
                              const SizedBox(height: 12),
                              Text(
                                _errorText(_error!),
                                textAlign: TextAlign.center,
                                style: TextStyle(color: scheme.onSurfaceVariant),
                              ),
                              const SizedBox(height: 6),
                              // Small and quotable, so a report like "it
                              // doesn't load" arrives saying which failure.
                              Text(
                                context.l10n.errorReference(_errorRef(_error!)),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: scheme.onSurfaceVariant
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                              const SizedBox(height: 16),
                              OutlinedButton(
                                onPressed: _loadListings,
                                child: Text(context.l10n.retry),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (_listings.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.search_off,
                                    size: 48, color: scheme.onSurfaceVariant),
                                const SizedBox(height: 12),
                                Text(
                                  // Only ever a category now: a text query lives on
                                  // the search screen and never empties this one.
                                  context.l10n
                                      .noListingsIn(_selectedLabel(context)),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: scheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    context.l10n
                                        .galleryTitle(_selectedLabel(context)),
                                    style: const TextStyle(
                                        fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                TextButton(
                                  onPressed: _seeAll,
                                  style: TextButton.styleFrom(
                                    foregroundColor: context.tokens.accentInk,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  child: Text(context.l10n.homeSeeAll),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Same principle as the trending row: one width,
                        // heights from the photos, the row as tall as its
                        // tallest card. A fixed-height ListView forced every
                        // card to one height and overflowed whichever photo
                        // or text size did not fit it.
                        SliverToBoxAdapter(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final item in gallery)
                                  Padding(
                                    key: ValueKey(item.id),
                                    padding: const EdgeInsets.only(right: 12.0),
                                    child: Builder(builder: (context) {
                                      // Badge and price only: a compact card
                                      // has no room for a spec line.
                                      final card = cardText(
                                          context, item, _categories,
                                          withSpec: false);
                                      return ItemCard(
                                        imageUrl: item.primaryImageUrl,
                                        title: item.title,
                                        price: card.price,
                                        priceTail: card.priceTail,
                                        badge: card.badge,
                                        sponsored: item.sponsored,
                                        highlighted: item.highlighted,
                                        location: item.city,
                                        distanceMeters: item.distanceMeters,
                                        isCompact: true,
                                        photoShape: PhotoShape.rail,
                                        onTap: () => _openItemDetail(item),
                                      );
                                    }),
                                  ),
                              ],
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 12.0),
                            child: Text(
                              context.l10n.recommendedForYou,
                              key: _recommendedKey,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),

                        SliverPadding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          sliver: ValueListenableBuilder<Set<String>>(
                            valueListenable: _favorites.favoriteIds,
                            // Masonry: each card goes into whichever column
                            // is shortest so far, so the columns stay level
                            // however tall the photos are. Lazy, like the
                            // SliverGrid it replaces — two Columns in a
                            // SliverToBoxAdapter built all forty cards at once
                            // and gave each one unbounded height to lay out in.
                            builder: (context, favIds, _) => SliverLayoutBuilder(
                              builder: (context, constraints) =>
                                  SliverMasonryGrid.count(
                                crossAxisCount:
                                    ItemCard.columnsFor(constraints.crossAxisExtent),
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 16,
                                childCount: _listings.length,
                                itemBuilder: (context, index) {
                                  final item = _listings[index];
                                  final card =
                                      cardText(context, item, _categories);
                                  return ItemCard(
                                    key: ValueKey(item.id),
                                    imageUrl: item.primaryImageUrl,
                                    title: item.title,
                                    price: card.price,
                                    priceTail: card.priceTail,
                                    specLine: card.specLine,
                                    badge: card.badge,
                                    sponsored: item.sponsored,
                                    highlighted: item.highlighted,
                                    location: item.city,
                                    distanceMeters: item.distanceMeters,
                                    photoShape: PhotoShape.feed,
                                    isFavorite: favIds.contains(item.id),
                                    onTap: () => _openItemDetail(item),
                                    onFavoriteToggle: () => _toggleFavorite(item),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],

                  // Clears the docked FAB, which overhangs the bar and would
                  // otherwise sit on top of the last row of cards — and the
                  // shipping button above it, which the 96 was never sized for.
                  SliverToBoxAdapter(
                      child: SizedBox(height: shippingButtonClearance(context))),
                ]),
              ),
            ),

            // The same search button again, pinned to the top once the header
            // has gone. The feed is long — forty cards — and without this,
            // searching from halfway down meant scrolling all the way back up
            // first. It reads as glass rather than as a solid bar so it stays
            // clearly on top of the feed rather than looking like a second
            // header that has always been there.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _FloatingSearch(
                visible: _searchPinned,
                onSearch: _openSearch,
              ),
            ),

            // Back to the top, once the feed is far enough down to need it.
            // Stacked just above the Ship button, which owns the corner above
            // the bar (shippingButtonClearance measures exactly that spot).
            Positioned(
              right: 16,
              bottom: shippingButtonClearance(context) + 16,
              child: _ScrollTopButton(visible: _showTop, onPressed: _scrollToTop),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small round button with an up arrow. Fades and shrinks away rather than
/// popping, and ignores taps while hidden.
class _ScrollTopButton extends StatelessWidget {
  const _ScrollTopButton({required this.visible, required this.onPressed});

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: AnimatedScale(
          scale: visible ? 1 : 0.8,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: Material(
            color: scheme.surface,
            elevation: 4,
            shadowColor: Colors.black26,
            shape: CircleBorder(side: BorderSide(color: scheme.outlineVariant)),
            clipBehavior: Clip.antiAlias,
            child: IconButton(
              tooltip: context.l10n.backToTop,
              onPressed: onPressed,
              icon: Icon(Icons.keyboard_arrow_up_rounded, color: scheme.onSurface),
            ),
          ),
        ),
      ),
    );
  }
}

/// The pinned bar.
///
/// Deliberately not a copy of the header. There, the field is a filled object
/// on the page with the pin next to it. Here the glass *is* the field: one
/// inset pill, no fill of its own and no second control, with the feed reading
/// through it — which is the point.
///
/// The pin does not travel up with it. "Near me" is a mode you set once and
/// leave set, so it belongs where you set it rather than following you down
/// forty cards, and taking it off leaves one target instead of two.
///
/// Slides rather than fades alone: appearing in place would look like a bar
/// that was always there and only just decided to paint itself, whereas coming
/// down from the top edge says where it came from — the header the user just
/// scrolled past.
class _FloatingSearch extends StatelessWidget {
  final bool visible;
  final VoidCallback onSearch;

  const _FloatingSearch({required this.visible, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 220);
    // Half the bar's height: a pill rather than a rounded box, which is what
    // the header's field already is at 48/16.
    const radius = 24.0;
    final scheme = Theme.of(context).colorScheme;
    return IgnorePointer(
      // Hidden means gone: a transparent bar that still swallows taps would
      // eat the first row of cards.
      ignoring: !visible,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, -1),
        duration: duration,
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: duration,
          // Inset and rounded, so it is an object floating over the feed
          // rather than a strip stuck to the top of it. Full width with square
          // ends read as chrome — part of the screen, always there; short of
          // the edges it reads as something that arrived.
          //
          // The padding sits inside the slide, so the bar clears the top edge
          // completely on the way out. Outside it, the gap would stay behind
          // and leave a sliver of glass showing at rest.
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            // Capped on a desktop: a pill the width of the window is a bar.
            child: Center(
              child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Breakpoints.form),
              child: FractionallySizedBox(
              widthFactor: 0.94,
              child: GlassSurface(
                sigma: 20,
                borderRadius: BorderRadius.circular(radius),
                child: InkWell(
                  onTap: onSearch,
                  borderRadius: BorderRadius.circular(radius),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 13, 18, 13),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded,
                            color: scheme.primary, size: 22),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            context.l10n.homeSearchHint,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              color: scheme.onSurfaceVariant.withAlpha(200),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The pin beside the search field.
///
/// Lime-filled when on, outlined when off — a fill reads on either ground,
/// which a lime glyph on white would not.
class _NearMeButton extends StatelessWidget {
  final bool active;
  final bool busy;
  final VoidCallback? onPressed;

  const _NearMeButton({
    required this.active,
    required this.busy,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(16);
    return Tooltip(
      message: context.l10n.homeNearMe,
      child: Material(
        color: active ? tokens.accentFill : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: active
              ? BorderSide.none
              : BorderSide(color: Theme.of(context).dividerColor),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: busy
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: scheme.onSurfaceVariant,
                      ),
                    )
                  : Icon(
                      active ? Icons.my_location : Icons.location_on_outlined,
                      size: 22,
                      color:
                          active ? tokens.onAccentFill : scheme.onSurfaceVariant,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
