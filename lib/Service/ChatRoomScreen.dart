import 'dart:math' as math;
import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Components/VerifiedBadge.dart';
import '../Components/courier_card.dart';
import '../api/courier_model.dart';
import '../Components/local_image.dart';
import '../Components/saved_note.dart';
import '../Screens/PublicProfileScreen.dart';
import '../Screens/ShippingRequestScreen.dart';
import '../api/api_client.dart';
import '../api/auth_service.dart';
import '../api/chat_attachment_cache.dart';
import '../api/models.dart';
import '../api/repositories.dart';
import '../api/shipping_draft.dart';
import '../api/shipping_model.dart';
import '../api/shipping_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../api/live_location.dart';
import '../api/location_share.dart';
import '../Components/location_bubble.dart';
import '../Components/report_sheet.dart';
import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import 'document_picker.dart';
import '../api/push_service.dart';
import '../Components/safe_bottom.dart';

/// A single chat thread.
///
/// The room paints the messages stored on the device at once, then asks the
/// server only for what is newer ([ChatRepository.syncThread]). A realtime
/// event for this thread syncs it again; the poll behind it is a backstop that
/// stays quiet while realtime is healthy and stops while the app is in the
/// background.
///
/// Sending is optimistic: the bubble is appended the moment Send is tapped and
/// only then reconciled with the server, so the thread never feels like it is
/// waiting on the network. Attachments follow the same path — the local file is
/// previewed while it uploads.
class ChatRoomScreen extends StatefulWidget {
  final Conversation conversation;

  const ChatRoomScreen({super.key, required this.conversation});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen>
    with WidgetsBindingObserver {
  // Sentinel stored in [_error] when the generic load failure fires. It is
  // translated in build(), since _sync() can run from initState (pre-build).
  static const _loadErrorSentinel = ' chatLoadError';

  /// Attachments above this never leave the device — the upload would stall on
  /// a mobile connection and Storage would reject it anyway.
  static const _maxAttachmentMb = 20;

  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _chat = ChatRepository.instance;

  List<Message> _messages = [];
  RealtimeChannel? _shares;

  /// Local files for messages still in flight, keyed by their temporary id, so
  /// an outgoing photo can be previewed before the server has ever seen it.
  final Map<String, XFile> _localFiles = {};

  bool _isLoading = true;
  String? _error;
  Timer? _poll;
  int _seq = 0;

  /// Realtime events for this thread, from the repository.
  StreamSubscription<String>? _changes;

  /// Messages the server confirmed that no sync has returned yet, by id.
  ///
  /// A send is stored on the device as soon as it is confirmed, but a sync
  /// that was already in flight can finish without it. Kept here until a sync
  /// includes it, so the bubble never blinks out in between.
  final Map<String, Message> _sentAwaitingSync = {};

  /// Why the messages on screen could not be brought up to date, or null.
  SavedReason? _savedReason;

  /// When a sync last succeeded. The poll skips while realtime is healthy
  /// and this is recent.
  DateTime? _lastSyncAt;

  /// The app is in the background: no poll, and realtime events wait for
  /// the resume, which syncs anyway.
  bool _paused = false;

  /// Threads whose shipping prompt has been waved away, by id.
  ///
  /// Persisted because a prompt that comes back every time the thread is
  /// reopened is not a suggestion, it is an advert.
  static const _shipPromptDismissedKey = 'chat_ship_prompt_dismissed';

  /// Starts true so the prompt cannot flash on screen before prefs are read.
  bool _shipPromptDismissed = true;

  /// A tap on a ship button is in flight — it fetches the full listing first.
  bool _fetchingListing = false;

  /// Who is delivering what this thread is about — the buyer's own shipping
  /// request, when there is one. Null hides the card.
  ChatCourier? _courier;

  String get _myId => AuthService.instance.userId ?? '';

  @override
  void initState() {
    super.initState();
    // Suppresses a notification for the thread that is already on screen. A
    // message arriving here is visible the moment it lands; a banner over the
    // top of it would be telling the user about something they are reading.
    PushService.activeConversationId = widget.conversation.id;
    // What this device already has, on the first frame. The sync below then
    // asks only for what is newer.
    final stored = _chat.storedMessages(widget.conversation.id);
    if (stored != null) {
      _messages = stored;
      _isLoading = false;
    }
    WidgetsBinding.instance.addObserver(this);
    // The live subscription is what delivers a reply as it is sent. It names
    // the threads that changed, so only this one's events sync this room.
    _changes = _chat.changedThreads
        .where((id) => id == widget.conversation.id)
        .listen((_) {
      // Not while in the background: nobody is reading, so nothing should be
      // marked read, and the resume syncs anyway.
      if (mounted && !_paused) _sync(markRead: true);
    });
    _startPoll();
    _sync(markRead: true);
    _watchShares();
    _loadCourier();
    _readShipPromptDismissal();
  }

  /// The backstop for a dropped socket. Every 45 s while realtime is down;
  /// while it is healthy, only when the last sync is five minutes old.
  void _startPoll() {
    _poll?.cancel();
    _poll = Timer.periodic(const Duration(seconds: 45), (_) {
      final last = _lastSyncAt;
      if (!_chat.liveHealthy.value || last == null ||
          DateTime.now().difference(last) >= const Duration(minutes: 5)) {
        _sync();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        // Nothing to poll for while nobody is looking.
        _paused = true;
        _poll?.cancel();
      case AppLifecycleState.resumed:
        if (!_paused) return;
        _paused = false;
        _startPoll();
        _sync(markRead: true);
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        // Inactive fires on every pull of the notification shade.
        break;
    }
  }

  /// Follow the location shares in this thread as they move.
  ///
  /// A share that moves writes no message, so nothing else in the app would
  /// notice: realtime fires on conversation rows and a sync asks only for
  /// messages newer than the stored ones. Without this the other person's pin
  /// would sit wherever it was when the thread was opened, which is worse than
  /// not showing it at all.
  void _watchShares() {
    _shares = Supabase.instance.client
        .channel('loc:${widget.conversation.id}')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'location_shares',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'conversation_id',
            value: widget.conversation.id,
          ),
          callback: (payload) {
            final share = LocationShare.fromJson(payload.newRecord);
            if (share == null || !mounted) return;
            setState(() {
              _messages = [
                for (final m in _messages)
                  if (m.location?.id == share.id) m.copyWith(location: share) else m,
              ];
              _sentAwaitingSync.updateAll((_, m) =>
                  m.location?.id == share.id ? m.copyWith(location: share) : m);
            });
            // And on the device, so the next paint from it is not behind.
            unawaited(_chat.patchStoredShare(widget.conversation.id, payload.newRecord));
          },
        )
        .subscribe();
  }

  @override
  void dispose() {
    if (PushService.activeConversationId == widget.conversation.id) {
      PushService.activeConversationId = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _changes?.cancel();
    final shares = _shares;
    if (shares != null) Supabase.instance.client.removeChannel(shares);
    _poll?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Unread as it stands now, not as it stood when this room was opened.
  ///
  /// `widget.conversation` is a snapshot taken at navigation time. Reading the
  /// count off it meant a thread opened with nothing unread never cleared
  /// again: a message arriving while the room was on screen bumped the tab
  /// badge, and the realtime-driven sync below declined to clear it because
  /// the snapshot still said zero — so the badge sat there claiming one unread
  /// while the user was looking straight at it. The repository's copy is
  /// refreshed by the same event that delivered the message, so ask that.
  int get _unread {
    for (final t in _chat.threads.value) {
      if (t.id == widget.conversation.id) return t.unread;
    }
    return widget.conversation.unread;
  }

  /// Bring the thread up to date: what is newer than the newest stored
  /// message, or a full page when the counts say something further back
  /// changed. Repaints only when something on screen would look different.
  Future<void> _sync({bool markRead = false}) async {
    try {
      final s = await _chat.syncThread(widget.conversation.id);
      if (!mounted) return;
      _lastSyncAt = DateTime.now();
      final ids = {for (final m in s.messages) m.id};
      _sentAwaitingSync.removeWhere((id, _) => ids.contains(id));
      // Keep anything this device hasn't successfully sent yet — a refresh
      // must never drop a pending upload or a failed message awaiting retry.
      // These are never stored, so a restart forgets them.
      final unsent =
          _messages.where((m) => m.sendState != MessageSendState.sent).toList();
      final next = [...s.messages, ..._sentAwaitingSync.values, ...unsent];
      if (s.changed || _isLoading || _error != null || _savedReason != null ||
          next.length != _messages.length) {
        // The list is reversed: offset 0 is the newest message. Somebody
        // scrolled up into the history is left where they are.
        final atBottom =
            !_scrollController.hasClients || _scrollController.offset < 80;
        setState(() {
          _messages = next;
          _isLoading = false;
          _error = null;
          _savedReason = null;
        });
        if (s.added > 0 && (atBottom || s.newestIsMine)) _scrollToBottom();
      }
      if (markRead && _unread > 0) {
        try {
          await _chat.markRead(widget.conversation.id);
        } catch (_) {
          // The thread is up to date on screen; the badge clears on the next
          // sync that reaches the server.
        }
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      if (_messages.isNotEmpty && !e.isGone) {
        // Keep what is painted and say why it is not fresh.
        setState(() {
          _savedReason = e.savedReason ?? SavedReason.serverUnavailable;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = e.isGone ? _loadErrorSentinel : e.message;
          _isLoading = false;
        });
      }
    } on StateError {
      // The account changed under this room; the shell is being replaced.
    } catch (_) {
      if (!mounted) return;
      if (_messages.isEmpty) {
        setState(() {
          _error = _loadErrorSentinel;
          _isLoading = false;
        });
      } else if (_isLoading) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ── Sending ───────────────────────────────────────────────────────────────

  String _tempId() => 'local:${DateTime.now().microsecondsSinceEpoch}_${_seq++}';

  /// Append the bubble immediately, then let [_deliver] catch the server up.
  void _sendText() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    _messageController.clear();

    final optimistic = Message(
      id: _tempId(),
      conversationId: widget.conversation.id,
      senderId: _myId,
      body: text,
      createdAt: DateTime.now(),
      sendState: MessageSendState.pending,
    );
    setState(() => _messages = [..._messages, optimistic]);
    _scrollToBottom();
    _deliver(optimistic);
  }

  void _sendFile(XFile file, String name) {
    final optimistic = Message(
      id: _tempId(),
      conversationId: widget.conversation.id,
      senderId: _myId,
      // The path drives both the file-name label and the image/doc decision.
      attachmentPath: name,
      createdAt: DateTime.now(),
      sendState: MessageSendState.pending,
    );
    _localFiles[optimistic.id] = file;
    setState(() => _messages = [..._messages, optimistic]);
    _scrollToBottom();
    _deliver(optimistic);
  }

  /// Upload (if needed) and post [optimistic], then swap it for the server row.
  /// A failure leaves the bubble in place marked failed, so nothing is lost and
  /// the user can retry with a tap.
  Future<void> _deliver(Message optimistic) async {
    try {
      final file = _localFiles[optimistic.id];
      // The optimistic bubble already carries the name the sender picked; reuse
      // it so the recipient sees "facture.pdf" and not the cache-staged name.
      final path = file == null
          ? null
          : await ListingsRepository.instance.uploadChatFile(
              file,
              filename: optimistic.attachmentName,
            );

      final sent = await _chat.send(
        widget.conversation.id,
        body: optimistic.body,
        attachmentPath: path,
      );
      if (!mounted) return;
      _localFiles.remove(optimistic.id);
      setState(() {
        // A sync can land between the post and its answer and bring the same
        // message back first; then the optimistic bubble just goes.
        final already = _messages.any((m) => m.id == sent.id);
        _messages = already
            ? [for (final m in _messages) if (m.id != optimistic.id) m]
            : [for (final m in _messages) if (m.id == optimistic.id) sent else m];
        _sentAwaitingSync[sent.id] = sent;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _messages = [
          for (final m in _messages)
            if (m.id == optimistic.id)
              m.copyWith(sendState: MessageSendState.failed)
            else
              m,
        ];
      });
    }
  }

  void _retry(Message failed) {
    setState(() {
      _messages = [
        for (final m in _messages)
          if (m.id == failed.id)
            m.copyWith(sendState: MessageSendState.pending)
          else
            m,
      ];
    });
    _deliver(failed);
  }

  // ── Attaching ─────────────────────────────────────────────────────────────

  /// Share where we are — once, or live for a while.
  Future<void> _shareLocation({required bool live}) async {
    final l10n = context.l10n;

    int minutes = 60;
    if (live) {
      final chosen = await showModalBottomSheet<int>(
        context: context,
        builder: (sheetContext) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(l10n.locChooseDuration,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              for (final option in [(15, l10n.locFor15), (60, l10n.locFor1h), (480, l10n.locFor8h)])
                ListTile(
                  title: Text(option.$2),
                  onTap: () => Navigator.pop(sheetContext, option.$1),
                ),
            ],
          ),
        ),
      );
      if (chosen == null) return;
      minutes = chosen;
    }

    final read = await LiveLocation.currentPosition();
    if (!mounted) return;
    final position = read.position;
    if (position == null) {
      _toastLocation(read.outcome);
      return;
    }

    try {
      final message = await ChatRepository.instance.shareLocation(
        widget.conversation.id,
        lat: position.latitude,
        lng: position.longitude,
        accuracyM: position.accuracy,
        live: live,
        minutes: minutes,
        locale: Localizations.localeOf(context).languageCode == 'fr' ? 'fr' : 'en',
      );
      if (!mounted) return;
      setState(() {
        if (!_messages.any((m) => m.id == message.id)) {
          _messages = [..._messages, message];
        }
        _sentAwaitingSync[message.id] = message;
      });
      _scrollToBottom();
      final share = message.location;
      if (live && share != null) LiveLocation.instance.follow(share);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.chatSendFailed)),
      );
    }
  }

  void _toastLocation(ShareOutcome outcome) {
    final l10n = context.l10n;
    final text = switch (outcome) {
      ShareOutcome.servicesOff => l10n.locServicesOff,
      ShareOutcome.denied => l10n.locDenied,
      ShareOutcome.deniedForever => kIsWeb ? l10n.locationDeniedWeb : l10n.locDeniedForever,
      _ => l10n.locFailed,
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _openAttachSheet() async {
    final l10n = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.chatAttachPhoto),
              onTap: () => Navigator.pop(sheetContext, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.chatAttachCamera),
              onTap: () => Navigator.pop(sheetContext, 'camera'),
            ),
            if (DocumentPicker.isSupported)
              ListTile(
                leading: const Icon(Icons.insert_drive_file_outlined),
                title: Text(l10n.chatAttachDocument),
                onTap: () => Navigator.pop(sheetContext, 'document'),
              ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: Text(l10n.locShareOnce),
              onTap: () => Navigator.pop(sheetContext, 'location'),
            ),
            ListTile(
              leading: const Icon(Icons.my_location),
              title: Text(l10n.locShareLive),
              onTap: () => Navigator.pop(sheetContext, 'location-live'),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.close),
              title: Text(l10n.chatAttachCancel),
              onTap: () => Navigator.pop(sheetContext),
            ),
          ],
        ),
      ),
    );
    if (choice == null) return;

    if (choice == 'location' || choice == 'location-live') {
      await _shareLocation(live: choice == 'location-live');
      return;
    }

    if (choice == 'document') {
      try {
        final picked = await DocumentPicker.pick();
        if (picked == null) return;
        _attachIfAllowed(picked.file, picked.name);
      } on PlatformException {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.chatUploadFailed)),
          );
        }
      }
      return;
    }

    final shot = await ImagePicker().pickImage(
      source: choice == 'camera' ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1600,
    );
    if (shot == null) return;
    _attachIfAllowed(shot, shot.name);
  }

  // Async because XFile has no synchronous length: a browser only knows a
  // file's size by asking the Blob for it.
  Future<void> _attachIfAllowed(XFile file, String name) async {
    final mb = await file.length() / (1024 * 1024);
    if (!mounted) return;
    if (mb > _maxAttachmentMb) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.chatFileTooLarge(_maxAttachmentMb)),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }
    _sendFile(file, name);
  }

  /// A signed URL expires, and the one on a stored message may be older than
  /// its window: ask for one that will still open before handing it over.
  Future<void> _openAttachment(Message m) async {
    final url = await _chat.freshAttachmentUrl(widget.conversation.id, m.id) ??
        m.attachmentUrl;
    if (url == null || !mounted) return;
    final ok = await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.chatOpenFailed)),
      );
    }
  }

  /// The list is reversed, so the bottom is offset 0 — a fixed point, not an
  /// estimate that grows as bubbles finish laying out.
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients || _scrollController.offset <= 0) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  /// created_at arrives as UTC, so it has to be converted before the hour is
  /// read off it. Without the toLocal() every message in the app was stamped an
  /// hour early in Cameroon, which nobody noticed until a location bubble
  /// printed the correct time directly beneath one that had not been.
  String _time(DateTime? at) {
    if (at == null) return '';
    final t = at.toLocal();
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  // ── Attachment rendering ──────────────────────────────────────────────────

  Widget _attachment(Message m, bool mine) {
    final cs = Theme.of(context).colorScheme;
    final local = _localFiles[m.id];

    if (m.attachmentIsImage) {
      // Keyed by the storage path, not the URL: the URL is signed afresh on
      // every full fetch, and the photo itself never changes.
      final image = local != null
          ? LocalImage(local.path, width: 180, fit: BoxFit.cover)
          : (m.attachmentUrl != null
              ? CachedNetworkImage(
                  imageUrl: m.attachmentUrl!,
                  cacheKey: 'chat:${m.attachmentPath}',
                  cacheManager: chatAttachmentCache,
                  width: 180,
                  fit: BoxFit.cover,
                  memCacheWidth: 360,
                  errorWidget: (_, _, _) => const SizedBox.shrink(),
                )
              : const SizedBox.shrink());
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: GestureDetector(
          onTap: m.attachmentUrl == null ? null : () => _openAttachment(m),
          child: ClipRRect(borderRadius: BorderRadius.circular(8), child: image),
        ),
      );
    }

    // Documents: a tappable chip showing the real file name.
    final fg = mine ? cs.onPrimary : cs.onSurface;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: InkWell(
        onTap: m.attachmentUrl == null ? null : () => _openAttachment(m),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: mine
                ? cs.onPrimary.withValues(alpha: 0.14)
                : cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.description_outlined, size: 20, color: fg),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: Text(
                  m.attachmentName ?? context.l10n.chatAttachmentLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: fg, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Three quarters of the screen on a phone. Capped, because a desktop
  /// window, or the right-hand pane of Messages, made a one-line message a
  /// 1000px strip.
  double get _bubbleMax =>
      math.min(MediaQuery.sizeOf(context).width * 0.75, 520);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final other = widget.conversation.counterparty;
    final name = other?.displayName ?? l10n.chatDefaultUser;
    final listing = widget.conversation.listing;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        // Tapping whoever you are talking to opens their profile — their shop,
        // whether the business is verified, and its support line. Deciding
        // whether to trust someone is most of what a first conversation is
        // for, and until now the name at the top of it did nothing.
        title: InkWell(
          onTap: other == null
              ? null
              : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PublicProfileScreen(
                        userId: other.id,
                        initialName: other.displayName,
                      ),
                    ),
                  ),
          child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: cs.onPrimary.withValues(alpha: 0.2),
              backgroundImage: (other?.avatarUrl?.isNotEmpty ?? false)
                  ? NetworkImage(other!.avatarUrl!)
                  : null,
              child: (other?.avatarUrl?.isNotEmpty ?? false)
                  ? null
                  : Text(
                      name.isEmpty ? '?' : name[0].toUpperCase(),
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: cs.onPrimary),
                    ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: cs.onPrimary)),
                      ),
                      // Knowing you are talking to a checked merchant rather
                      // than an anonymous account matters most here, before any
                      // money is discussed.
                      if (other?.isCompany ?? false) ...[
                        const SizedBox(width: 4),
                        const VerifiedBadge(dense: true, size: 15),
                      ],
                    ],
                  ),
                  Text(
                    listing?.title ??
                        (widget.conversation.isShipping
                            ? shippingStatusLabel(
                                l10n, widget.conversation.shipping?.status)
                            // A support thread has no listing and no subject, so
                            // without this it fell through to the word
                            // "Listing" — under the support desk's own name.
                            : widget.conversation.isSupport
                                ? l10n.supportThreadTitle
                                : widget.conversation.subjectTitle ??
                                    l10n.chatDefaultListing),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 11,
                        color: cs.onPrimary.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right,
                size: 20, color: cs.onPrimary.withValues(alpha: 0.7)),
          ],
        ),
        ),
      ),
      body: Column(
        children: [
          // What the conversation is about.
          if (listing != null)
            Container(
              padding: const EdgeInsets.all(10),
              color: cs.surface,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      listing.primaryImageUrl,
                      width: 45,
                      height: 45,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          width: 45,
                          height: 45,
                          color: cs.surfaceContainerHighest),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(listing.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                        Text(listing.displayPrice,
                            style: TextStyle(
                                color: cs.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                      ],
                    ),
                  ),
                  // The row already names the thing being discussed and is
                  // otherwise inert, so the way to have it delivered costs no
                  // height here and reads as belonging to the product.
                  if (_showsShipping) _shipStripButton(),
                ],
              ),
            ),

          if (_courier != null) CourierCard(courier: _courier!),

          // The messages below are what the device had: say why they could
          // not be brought up to date. Renders nothing once a sync succeeds.
          if (!_isLoading && _error == null && _messages.isNotEmpty)
            SavedNote(reason: _savedReason),

          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                                _error == _loadErrorSentinel
                                    ? l10n.chatLoadError
                                    : _error!,
                                style: TextStyle(color: cs.onSurfaceVariant)),
                            const SizedBox(height: 12),
                            OutlinedButton(
                                onPressed: () => _sync(),
                                child: Text(l10n.chatTryAgain)),
                          ],
                        ),
                      )
                    : _messages.isEmpty
                        ? Center(
                            child: Text(l10n.chatEmpty,
                                style: TextStyle(color: cs.onSurfaceVariant)),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            // Anchored at the bottom, as chat apps are: the
                            // newest message is item 0 and sits just above the
                            // composer. It used to run top-down and jump to
                            // maxScrollExtent after each change, but that
                            // figure is an estimate until every bubble below
                            // has been laid out — a photo or a long message
                            // grew it after the jump, and the last message was
                            // left half under the composer (Product Workspace,
                            // "chart screen fix"). The keyboard opening no
                            // longer hides it either: offset 0 is the bottom.
                            reverse: true,
                            // Padding stays visual under reverse: the bottom
                            // figure is the room under the newest bubble.
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                            // The screening notice is the last item, so it
                            // sits above the oldest message.
                            itemCount: _messages.length + 1,
                            itemBuilder: (context, index) {
                              if (index == _messages.length) return _screeningNotice();
                              final i = _messages.length - 1 - index;
                              final m = _messages[i];
                              final mine = m.senderId == _myId;
                              final moderated = mine && (m.isHeld || m.isRejected);
                              return Align(
                                alignment: mine
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: GestureDetector(
                                  onTap:
                                      m.hasFailed ? () => _retry(m) : null,
                                  // Someone else's message can be reported;
                                  // it then goes to the review queue with the
                                  // reason the reporter chose.
                                  onLongPress: !mine && !m.isPending
                                      ? () => showReportSheet(
                                            context,
                                            targetType: 'message',
                                            targetId: m.id,
                                            title: l10n.chatReportMessage,
                                          )
                                      : null,
                                  // And a right-click, which is what a mouse
                                  // has instead of a long press.
                                  onSecondaryTap: !mine && !m.isPending
                                      ? () => showReportSheet(
                                            context,
                                            targetType: 'message',
                                            targetId: m.id,
                                            title: l10n.chatReportMessage,
                                          )
                                      : null,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 2),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 10),
                                        constraints: BoxConstraints(
                                            maxWidth: _bubbleMax),
                                        decoration: BoxDecoration(
                                          color: mine
                                              ? cs.primary
                                              : cs.surface,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        // A message still in flight is dimmed
                                        // until the server confirms it.
                                        child: Opacity(
                                          opacity: m.isPending ? 0.75 : moderated ? 0.6 : 1,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // On a delivery thread the rider
                                              // writes here too: say so, so a
                                              // rider is never taken for the desk.
                                              if (!mine && m.isFromRider)
                                                Padding(
                                                  padding: const EdgeInsets.only(bottom: 4),
                                                  child: Text(
                                                    [
                                                      l10n.chatRiderLabel,
                                                      if ((m.senderName ?? '').isNotEmpty) m.senderName!,
                                                      if ((m.senderCompany ?? '').isNotEmpty) m.senderCompany!,
                                                    ].join(' · '),
                                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: context.tokens.accentInk),
                                                  ),
                                                ),
                                              if (m.location != null)
                                                LocationBubble(
                                                    share: m.location!,
                                                    mine: mine),
                                              if (m.hasAttachment)
                                                _attachment(m, mine),
                                              if ((m.body ?? '').isNotEmpty)
                                                Text(
                                                  m.body!,
                                                  style: TextStyle(
                                                      color: mine
                                                          ? cs.onPrimary
                                                          : cs.onSurface),
                                                ),
                                              const SizedBox(height: 3),
                                              Row(
                                                mainAxisSize:
                                                    MainAxisSize.min,
                                                children: [
                                                  Text(_time(m.createdAt),
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          color: mine
                                                              ? cs.onPrimary
                                                                  .withValues(
                                                                      alpha:
                                                                          0.7)
                                                              : cs.onSurfaceVariant)),
                                                  if (mine) ...[
                                                    const SizedBox(width: 4),
                                                    _statusIcon(m),
                                                  ],
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (m.hasFailed)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 8, right: 4),
                                          child: Text(
                                            l10n.chatSendFailed,
                                            style: const TextStyle(
                                                fontSize: 10,
                                                color: AppColors.danger),
                                          ),
                                        )
                                      else if (moderated)
                                        _moderationNote(m)
                                      else
                                        const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
          ),

          if (_showsShipPrompt) _shipPrompt(),

          // Composer
          Container(
            padding: const EdgeInsets.fromLTRB(6, 8, 12, 12),
            color: cs.surface,
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    color: cs.primary,
                    tooltip: l10n.chatAttach,
                    onPressed: _openAttachSheet,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: l10n.chatInputHint,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none),
                        filled: true,
                        fillColor: cs.surfaceContainerHighest,
                      ),
                      onSubmitted: (_) => _sendText(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: cs.primary,
                    // Always live: sending no longer blocks on the network.
                    child: IconButton(
                      icon: Icon(Icons.send, color: cs.onPrimary, size: 20),
                      onPressed: _sendText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Asking us to ship what is being discussed.
  //
  // Two ways in, because they answer two different moments. The button on the
  // listing strip is always there for somebody who already knows they want it
  // delivered; the prompt above the composer only appears once both sides have
  // spoken, which is when "how do I get it" stops being hypothetical. Either
  // one lands on the same form the product page opens, prefilled the same way.
  // ---------------------------------------------------------------------

  /// Whether asking us to ship is on offer in this thread at all.
  ///
  /// Never on the desk's own threads: a shipping thread *is* a request, so
  /// offering to start one inside it is circular, and support does not sell.
  bool get _showsShipping =>
      ShippingRepository.instance.enabled &&
      !widget.conversation.isShipping &&
      !widget.conversation.isSupport;

  /// Both sides have said something.
  ///
  /// Before that there is nothing to deliver yet — the prompt would be an
  /// advert on an empty thread rather than an answer to a question somebody
  /// has actually reached.
  bool get _conversationMoved =>
      _messages.any((m) => m.senderId == _myId) &&
      _messages.any((m) => m.senderId != _myId);

  bool get _showsShipPrompt =>
      _showsShipping && _conversationMoved && !_shipPromptDismissed;

  Future<void> _readShipPromptDismissal() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dismissed =
          prefs.getStringList(_shipPromptDismissedKey) ?? const <String>[];
      if (mounted) {
        setState(() =>
            _shipPromptDismissed = dismissed.contains(widget.conversation.id));
      }
    } catch (_) {
      // Prefs are unavailable. Leaving it dismissed is the quiet failure.
    }
  }

  Future<void> _dismissShipPrompt() async {
    setState(() => _shipPromptDismissed = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final dismissed =
          prefs.getStringList(_shipPromptDismissedKey) ?? const <String>[];
      if (dismissed.contains(widget.conversation.id)) return;
      // Bounded: this only ever has to remember the threads still open enough
      // to be revisited, and an unbounded list in prefs grows forever.
      final next = [...dismissed, widget.conversation.id];
      await prefs.setStringList(
        _shipPromptDismissedKey,
        next.length <= 100 ? next : next.sublist(next.length - 100),
      );
    } catch (_) {
      // It stays gone for this visit either way.
    }
  }

  /// Where the goods are: the seller's city, whichever side of it we are on.
  ///
  /// Only used when the thread has no listing to read a city off — with one,
  /// the listing's own city is better, and the form reads it itself.
  String? get _sellerCity {
    final conversation = widget.conversation;
    final city = conversation.role == 'seller'
        ? AuthService.instance.me.value?.profile?.city
        : conversation.counterparty?.city;
    final trimmed = (city ?? '').trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// The thread carries a trimmed listing — enough to draw the strip, not
  /// enough to fill the form.
  ///
  /// Fetching the real one is what makes arriving from a chat prefill exactly
  /// what arriving from the product page prefills. A failed fetch falls back
  /// to the trimmed row rather than making them start from nothing.
  /// Only the buyer has a request to show; the server enforces it too.
  Future<void> _loadCourier() async {
    if (widget.conversation.role != 'buyer' || widget.conversation.isSupport) return;
    final c = await fetchChatCourier(widget.conversation.id);
    if (mounted && c != null) setState(() => _courier = c);
  }

  Future<Listing?> _fullListing() async {
    final partial = widget.conversation.listing;
    if (partial == null) return null;
    try {
      return await ListingsRepository.instance.detail(partial.id);
    } catch (_) {
      return partial;
    }
  }

  Future<void> _shipThis() async {
    if (_fetchingListing) return;
    if (AuthService.instance.session == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.shipSignInRequired)),
      );
      return;
    }

    setState(() => _fetchingListing = true);
    final listing = await _fullListing();
    if (!mounted) return;
    setState(() => _fetchingListing = false);

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ShippingRequestScreen(
          initialListing: listing,
          // Arriving from a thread about a product answers the chooser; a
          // thread about nothing in particular does not, so leave it open.
          initialSource: listing == null ? null : ShippingSource.mambanda,
          initialFromCity: listing == null ? _sellerCity : null,
        ),
      ),
    );
  }

  /// A · on the strip that already names the product.
  ///
  /// Material and InkWell rather than an `OutlinedButton`, which cannot live
  /// here: a `Row` measures its non-flexible children at unbounded width, and
  /// `ButtonStyleButton` forwards that infinity straight through its
  /// `minimumSize` constraint to the `Material` underneath, which then fails
  /// `performLayout`. That assert kills the layout of the whole body — strip,
  /// messages and composer together — so the screen goes blank rather than
  /// showing an error. `ItemDetailScreen` gets away with an `OutlinedButton`
  /// only because it wraps it in a `SizedBox(width: 50, height: 50)`.
  ///
  /// `MainAxisSize.min` is what shrink-wraps this one, and it is the same
  /// construction as the prompt below, so the two ways in match.
  Widget _shipStripButton() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        shape: StadiumBorder(
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _fetchingListing ? null : _shipThis,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _fetchingListing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.local_shipping_outlined,
                        size: 18, color: context.tokens.accentInk),
                const SizedBox(width: 6),
                Text(context.l10n.chatShipAction,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// B · above the composer, once the conversation has actually moved.
  Widget _shipPrompt() {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final label = widget.conversation.listing != null
        ? context.l10n.chatShipPrompt
        : context.l10n.chatShipPromptGeneric;

    return Container(
      width: double.infinity,
      color: cs.surface,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Material(
          color: cs.surfaceContainerHighest,
          shape: StadiumBorder(
            side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.6)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: _fetchingListing ? null : _shipThis,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.local_shipping_outlined,
                          size: 18, color: context.tokens.accentInk),
                      const SizedBox(width: 8),
                      Text(label,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: _dismissShipPrompt,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(4, 8, 10, 8),
                  child: Tooltip(
                    message: context.l10n.chatShipDismiss,
                    child: Icon(Icons.close,
                        size: 16, color: cs.onSurfaceVariant),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The one line at the top of every chat: screening is not a secret.
  Widget _screeningNotice() {
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(Icons.shield_outlined, size: 13, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(l10n.chatScreeningNotice,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          const SizedBox(width: 4),
          InkWell(
            onTap: () => launchUrl(
              Uri.parse('https://mambandamarket.com/privacy'),
              mode: LaunchMode.externalApplication,
            ),
            child: Text(l10n.chatScreeningLearnMore,
                style: TextStyle(
                    fontSize: 11,
                    color: cs.onSurfaceVariant,
                    decoration: TextDecoration.underline)),
          ),
        ],
      ),
    );
  }

  /// Under my own held or rejected message: what happened, why, and the way
  /// to ask a person to look again.
  Widget _moderationNote(Message m) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final reason = m.moderationReasonFor(lang);
    final color = m.isRejected ? AppColors.danger : cs.onSurfaceVariant;
    return Container(
      constraints: BoxConstraints(maxWidth: _bubbleMax),
      padding: const EdgeInsets.only(bottom: 10, right: 4, top: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(m.isHeld ? Icons.hourglass_empty : Icons.block, size: 12, color: color),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  m.isHeld ? l10n.chatHeldLabel : l10n.chatRejectedLabel,
                  style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          if (reason != null && reason.isNotEmpty)
            Text(reason,
                textAlign: TextAlign.end,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          if (m.moderationAppealed)
            Text(l10n.chatReviewRequested,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant))
          else
            TextButton(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () => _askForReview(m),
              child: Text(l10n.chatAskReview, style: const TextStyle(fontSize: 12)),
            ),
        ],
      ),
    );
  }

  Future<void> _askForReview(Message m) async {
    final l10n = context.l10n;
    final note = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _AppealSheet(),
    );
    if (note == null || !mounted) return;
    try {
      await _chat.appeal(m.id, note: note, conversationId: widget.conversation.id);
      if (!mounted) return;
      setState(() {
        _messages = [
          for (final x in _messages) if (x.id == m.id) x.copyWith(moderationAppealed: true) else x,
        ];
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.chatAppealSent)));
    } on ApiException catch (e) {
      if (!mounted) return;
      // 409: already asked. Show it as asked rather than as an error.
      if (e.statusCode == 409) {
        setState(() {
          _messages = [
            for (final x in _messages) if (x.id == m.id) x.copyWith(moderationAppealed: true) else x,
          ];
        });
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.chatAppealError)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.chatAppealError)));
    }
  }

  Widget _statusIcon(Message m) {
    // These sit inside the outgoing bubble, which is filled with the brand
    // colour — everything here has to be an `onPrimary` tint to stay legible
    // against lime in the dark theme as well as near-black in the light one.
    final onBubble = Theme.of(context).colorScheme.onPrimary;
    if (m.isHeld || m.isRejected) {
      return Icon(m.isHeld ? Icons.hourglass_empty : Icons.block,
          size: 13, color: onBubble.withValues(alpha: 0.7));
    }
    if (m.hasFailed) {
      return const Icon(Icons.error_outline, size: 13, color: AppColors.danger);
    }
    if (m.isPending) {
      return Icon(Icons.schedule,
          size: 13, color: onBubble.withValues(alpha: 0.7));
    }
    // Read vs delivered is carried by the glyph (done_all vs done); the read
    // state just gets the fuller-strength tint.
    return Icon(
      m.isRead ? Icons.done_all : Icons.done,
      size: 13,
      color: m.isRead ? onBubble : onBubble.withValues(alpha: 0.7),
    );
  }
}

/// The note that goes with a request for review. Owns its controller, so
/// the sheet's closing animation never touches a disposed one.
class _AppealSheet extends StatefulWidget {
  @override
  State<_AppealSheet> createState() => _AppealSheetState();
}

class _AppealSheetState extends State<_AppealSheet> {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, safeBottom(context)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.chatAppealTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(l10n.chatAppealBody),
          const SizedBox(height: 12),
          TextField(
            controller: _note,
            minLines: 2,
            maxLines: 4,
            maxLength: 1000,
            decoration: InputDecoration(hintText: l10n.chatAppealHint),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(context, _note.text.trim()),
              child: Text(l10n.chatAppealSend),
            ),
          ),
        ],
      ),
    );
  }
}
