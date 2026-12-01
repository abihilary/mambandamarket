import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'api_client.dart';
import 'config.dart';
import 'remote_config.dart';
import 'models.dart';
import 'notification_repository.dart';
import 'push_service.dart';
import 'saved_state.dart';

/// Where Google sends the user back after consent.
///
/// On mobile this is a custom scheme handled by the app (registered in the
/// Android manifest and iOS Info.plist).
const String kOAuthRedirect = 'com.mabanda.mambandamarket://login-callback';

/// Where the password-recovery email link returns the user.
///
/// Supabase opens this after the user clicks "reset password" in their inbox;
/// the app receives a `passwordRecovery` auth event and can then set a new
/// password using the short-lived recovery session.
const String kPasswordResetRedirect =
    'com.mabanda.mambandamarket://password-reset';

/// Where auth flows return to, for whichever platform this is running on.
///
/// On web this must be the page's own origin. Passing null there does not mean
/// "come back here" — Supabase falls back to the project's Site URL, which is
/// the marketing site, so the user would finish signing in and land on a page
/// that is not the app at all, with the session left behind in a redirect they
/// never saw. Both web origins are on the project's redirect allowlist.
String _redirectFor(String mobileScheme) =>
    kIsWeb ? Uri.base.origin : mobileScheme;

/// How a sign-up attempt ended.
///
/// `alreadyRegistered` exists because Supabase does not treat a duplicate
/// address as an error — it answers as though the account were new so the
/// endpoint cannot be used to discover who has registered. The caller has to
/// distinguish it, or someone with an existing account is told to check their
/// email for a message that will never come.
enum SignUpOutcome {
  /// Confirmations are off: there is a session and the profile is synced.
  signedIn,

  /// Account created; the user must confirm by email before signing in.
  confirmationRequired,

  /// The address already has an account. Send them to sign-in instead.
  alreadyRegistered,
}

/// Authentication + the signed-in user's profile.
///
/// Supabase Auth issues the JWT; the Core API turns it into a `profiles` row via
/// `/auth/sync` on first sign-in. The same token authenticates every API call
/// (and later the Chat API), so there is one identity across the whole product.
class AuthService {
  AuthService._() : _lastUid = Supabase.instance.client.auth.currentUser?.id {
    _client.auth.onAuthStateChange.listen((state) async {
      // Before anything else, including the recovery early return: a
      // different account (or none) means nothing of the previous one may
      // stay in memory or in flight. The first event of a launch, a token
      // refresh and a profile update keep the same uid and change nothing.
      final uid = state.session?.user.id;
      if (uid != _lastUid) {
        _lastUid = uid;
        await SavedState.switchTo(uid);
      }

      final signedIn = state.session != null;
      isSignedIn.value = signedIn;

      // Arriving from a recovery link. Supabase grants a limited session whose
      // only purpose is setting a new password — flag it so the app routes to
      // the reset screen instead of dropping the user into the marketplace.
      if (state.event == AuthChangeEvent.passwordRecovery) {
        passwordRecoveryRequested.value = true;
        return;
      }

      if (!signedIn) {
        me.value = null;
        needsRoleSelection.value = false;
        return;
      }
      // OAuth completes outside our sign-in methods (the user returns via the
      // deep link), so finish the job here — this is the one place every
      // successful sign-in passes through.
      if (state.event == AuthChangeEvent.signedIn) {
        debugPrint('[auth] signedIn event received, resolving session...');
        final user = state.session!.user;
        final meta = user.userMetadata;
        final signupName =
            meta?['full_name'] as String? ?? meta?['name'] as String?;
        // Role chosen at sign-up. The email flow stashes it in user_metadata so
        // it survives the confirmation gap (no session there to sync it);
        // Google sign-ups carry no role yet.
        final metaRole = meta?['role'] as String?;
        try {
          // Load the profile first — with a timeout so a slow API doesn't hang
          // the login screen indefinitely.
          debugPrint('[auth] fetching profile from core API...');
          final loaded = await refreshMe().timeout(const Duration(seconds: 12));
          debugPrint('[auth] profile resolution: ${loaded?.profile == null ? 'NEW ACCOUNT' : 'EXISTING ACCOUNT'}');
          if (loaded?.profile == null) {
            if (metaRole != null && metaRole.isNotEmpty) {
              // Email sign-up: materialize the profile with the chosen role +
              // name, then send seller/business on to the subscription step.
              await syncProfile(role: metaRole, displayName: signupName);
              await refreshMe();
              needsRoleSelection.value = false;
              noteNewAccount(social: false);
              if (metaRole == 'individual_seller' || metaRole == 'business') {
                pendingSubscriptionRole = metaRole;
              }
            } else if (RemoteConfig.instance.roleSelectionEnabled) {
              // Social sign-up with no role yet → must pick one before entering,
              // rather than silently defaulting to buyer.
              pendingOAuthDisplayName = signupName;
              needsRoleSelection.value = true;
            } else {
              // Not asking: create the profile with the configured role and let
              // them straight in. The sync carries any code parked from an
              // invite link and applies it as the account is born; the notice
              // tells the shell to say "Invited by X", or to offer the
              // optional code step when nothing was parked.
              await syncProfile(
                role: RemoteConfig.instance.defaultSignupRole,
                displayName: signupName,
              );
              await refreshMe();
              needsRoleSelection.value = false;
              noteNewAccount(social: true);
            }
          } else {
            needsRoleSelection.value = false;
          }
          // A code parked at sign-up can only be claimed once a profile exists.
          // This handler is the one place every sign-in passes through — email,
          // Google, or a session restored at launch — so claiming here is what
          // makes a referral survive any route through onboarding. It is a
          // no-op when nothing is parked. Skipped while role selection is
          // pending: there is no profile yet to attach the referral to, and
          // RoleSelectionScreen claims it as soon as it creates one.
          if (!needsRoleSelection.value) await redeemPendingReferral();
        } catch (e, stack) {
          debugPrint('[auth] session resolution failed: $e');
          debugPrintStack(stackTrace: stack, label: '[auth]');
          // Non-fatal: the app still works, /me just retries later.
        } finally {
          // Signal screens that routing can now proceed (profile loaded and the
          // new-account decision made) — so they never navigate on a
          // half-resolved session.
          signInResolved.value++;
        }
      }
    });
    isSignedIn.value = _client.auth.currentSession != null;
  }
  static final AuthService instance = AuthService._();

  final SupabaseClient _client = Supabase.instance.client;

  /// The account the app's memory currently belongs to. Set from the restored
  /// session before the listener starts, so the launch's first event (same
  /// uid) does not wipe what was just painted from the device.
  String? _lastUid;

  /// Current session state, for reactive UI (splash routing, account screen).
  final ValueNotifier<bool> isSignedIn = ValueNotifier(false);

  /// Profile + entitlements from `/me`; null until loaded or when signed out.
  final ValueNotifier<Me?> me = ValueNotifier(null);

  /// Fires when the user arrives from a password-recovery link, so the app can
  /// show the "set a new password" screen.
  final ValueNotifier<bool> passwordRecoveryRequested = ValueNotifier(false);

  /// True after a social (Google) sign-in for an account that has no profile
  /// yet — the app must ask which kind of account to create before entering.
  /// Cleared once a role is chosen (or on sign-out).
  final ValueNotifier<bool> needsRoleSelection = ValueNotifier(false);

  /// Bumped once a sign-in has been fully processed (profile loaded and, for
  /// social sign-ups, [needsRoleSelection] decided). Auth screens wait on this
  /// before routing so they don't navigate on a half-resolved session.
  final ValueNotifier<int> signInResolved = ValueNotifier(0);

  /// What to tell a brand-new account about referrals, once it reaches the
  /// app: "Invited by X" when its sign-up claimed a code, or the optional
  /// "Have a referral code?" step for a Google sign-up that arrived without
  /// one. Set by [noteNewAccount]; shown and cleared by the main shell, which
  /// every new account lands on whatever route it took — including the web,
  /// where Google sign-in reloads the page and no auth screen survives to
  /// show it.
  final ValueNotifier<ReferralNotice?> referralNotice = ValueNotifier(null);

  /// The verdict on the code sent with the last /auth/sync, if one was sent.
  SyncReferral? lastSyncReferral;
  String? _notedNewAccount;

  /// Record what a just-created account should be told. [social] accounts
  /// never saw the sign-up form's code field, so only they are offered the
  /// step when no code was claimed — and only while the server says the
  /// account may still claim one.
  void noteNewAccount({required bool social}) {
    // Several places can be the one that creates the profile (the sign-in
    // handler, the splash, role selection) and on the web two of them race.
    // The account is new once.
    final uid = userId;
    if (uid == null || _notedNewAccount == uid) return;
    _notedNewAccount = uid;
    final r = lastSyncReferral;
    if (r != null && r.ok) {
      referralNotice.value = ReferralNotice.invited(r.referrerName);
    } else if (social && (r == null || r.canStillClaim)) {
      referralNotice.value = const ReferralNotice.askForCode();
    }
  }

  /// The name Google gave us, kept so the role-selection step can persist it
  /// alongside the chosen role when it finally creates the profile.
  String? pendingOAuthDisplayName;

  /// Set when a brand-new seller/business account is first established (the
  /// email flow after confirmation, or an immediate signup), so the sign-in
  /// resolver sends them to the subscription step once — mirroring the Google
  /// role-selection flow. Consumed (cleared) by the resolver.
  String? pendingSubscriptionRole;

  Session? get session => _client.auth.currentSession;
  User? get user => _client.auth.currentUser;
  String? get userId => user?.id;

  /// True once the address has been confirmed. Unconfirmed accounts can exist
  /// (and even hold a session) when confirmations are enabled, so screens use
  /// this to nudge rather than assume.
  bool get isEmailConfirmed => user?.emailConfirmedAt != null;

  /// Effective moderation state from the last `/me` load (active by default).
  Moderation get moderation => me.value?.moderation ?? const Moderation();

  /// A blocked or actively-suspended account must be sent to the blocker screen
  /// instead of into the app.
  bool get isAccountRestricted => moderation.isRestricted;

  Future<void> signIn({required String email, required String password}) async {
    await _client.auth.signInWithPassword(email: email, password: password);
    // Profile materialization + entitlements happen in the onAuthStateChange
    // handler (the single path every sign-in takes), which also applies the
    // role chosen at sign-up. Syncing here too would race that and could create
    // the profile as a plain buyer before the chosen role is read back.
  }

  Future<SignUpOutcome> signUp({
    required String email,
    required String password,
    String? displayName,
    String role = 'buyer',
  }) async {
    // Carry the chosen role + name in user_metadata so they survive the email
    // confirmation gap (with confirmations on there's no session yet, hence
    // nothing to sync). onAuthStateChange reads them back and materializes the
    // profile on the first successful sign-in.
    final res = await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        if (displayName != null && displayName.trim().isNotEmpty)
          'full_name': displayName.trim(),
        'role': role,
      },
    );

    // Signing up with an address that already has an account is NOT an error
    // in Supabase: it returns a session-less user so the response cannot be
    // used to enumerate who is registered. Left unhandled that shows "check
    // your email" to someone who already has an account and is simply trying
    // to sign in — they wait for a mail that never arrives.
    //
    // The tell is an empty identity list, which only ever happens in this case.
    if (session == null && (res.user?.identities?.isEmpty ?? false)) {
      return SignUpOutcome.alreadyRegistered;
    }
    // Confirmations disabled ⇒ signed in immediately; sync now and flag the
    // subscription step for paid roles.
    if (session != null) {
      await syncProfile(displayName: displayName, role: role);
      await refreshMe();
      if (role == 'individual_seller' || role == 'business') {
        pendingSubscriptionRole = role;
      }
      return SignUpOutcome.signedIn;
    }
    return SignUpOutcome.confirmationRequired;
  }

  /// Google sign-in. Opens the consent screen; on mobile the user returns to
  /// the app through the deep link and `onAuthStateChange` finishes the job
  /// (profile sync + entitlements), so callers just await this and react to
  /// the session appearing.
  ///
  /// Returns false if the user dismissed the consent screen.
  /// Sign in with Google.
  ///
  /// Native where it can be: Android already knows which accounts are on the
  /// phone, so the right experience is the system account sheet, not a trip out
  /// to a browser and back. The hosted flow also shows the raw Supabase
  /// project host on the consent screen, which is the other reason to leave it.
  ///
  /// Falls back to the hosted flow when [AppConfig.hasNativeGoogleSignIn] is
  /// false, when the platform has no native support (web), and when the native
  /// attempt fails for any reason other than the user backing out. A broken
  /// native path must never be the end of the road: this is the only social
  /// sign-in the app has.
  Future<GoogleAuthOutcome> signInWithGoogle() async {
    if (!kIsWeb && AppConfig.hasNativeGoogleSignIn) {
      try {
        await _signInWithGoogleNatively();
        return GoogleAuthOutcome.session;
      } on _GoogleCancelled {
        // Backing out of the account sheet means "no", not "try it the other
        // way", so this stops here rather than falling through to the browser.
        return GoogleAuthOutcome.cancelled;
      } catch (e, stack) {
        debugPrint('[auth] native Google sign-in failed, falling back: $e');
        debugPrintStack(stackTrace: stack, label: '[auth]');
      }
    }
    final opened = await _client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: _redirectFor(kOAuthRedirect),
      authScreenLaunchMode:
          kIsWeb ? LaunchMode.platformDefault : LaunchMode.externalApplication,
    );
    return opened ? GoogleAuthOutcome.browserOpened : GoogleAuthOutcome.failed;
  }

  /// The system account sheet, exchanged for a Supabase session.
  ///
  /// Supabase verifies the ID token's signature and audience itself, so nothing
  /// here has to be trusted: a forged token fails at the server.
  Future<void> _signInWithGoogleNatively() async {
    final google = GoogleSignIn.instance;
    if (!google.supportsAuthenticate()) {
      throw StateError('platform has no native Google sign-in');
    }
    await google.initialize(serverClientId: AppConfig.googleWebClientId);

    final GoogleSignInAccount account;
    try {
      account = await google.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const _GoogleCancelled();
      }
      rethrow;
    }

    final idToken = account.authentication.idToken;
    if (idToken == null) {
      // Almost always a configuration fault rather than a runtime one: the
      // signing certificate on the Android OAuth client not matching the build,
      // or serverClientId pointing at something that is not the web client.
      throw StateError('Google returned no ID token');
    }

    // Optional for Supabase, and requested separately because Google's own
    // guidance is to keep authentication and authorization apart. Null is a
    // normal answer, not a failure.
    String? accessToken;
    try {
      final authorization = await account.authorizationClient
          .authorizationForScopes(const ['email', 'profile']);
      accessToken = authorization?.accessToken;
    } catch (_) {}

    await _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  /// Set when a reset is requested, read when the app next starts.
  ///
  /// The link's PASSWORD_RECOVERY event is emitted inside
  /// `Supabase.initialize()` — `detectSessionInUri` exchanges the code there,
  /// and that call completes before `runApp`, before this service is first
  /// touched, and so before anything is listening. A broadcast stream does not
  /// replay, so the event is simply gone by the time the app can react, and
  /// the user lands on sign-in instead of the reset screen.
  ///
  /// Remembering the intent at the point it is expressed survives that gap.
  /// It is per-device, which costs nothing: PKCE already requires the link to
  /// be opened where it was requested, since the code verifier lives in this
  /// same storage.
  static const _pendingRecoveryKey = 'pending_password_recovery';

  /// Email a password-recovery link.
  ///
  /// Deliberately does not reveal whether the address has an account — the
  /// caller shows the same confirmation either way, so this can't be used to
  /// enumerate registered users.
  Future<void> sendPasswordReset(String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_pendingRecoveryKey, true);
    } catch (_) {
      // Worst case the app misses the hand-off and the user asks again.
    }
    await _client.auth.resetPasswordForEmail(
      email.trim(),
      redirectTo: _redirectFor(kPasswordResetRedirect),
    );
  }

  /// Whether this launch is the return leg of a password reset. Reads once.
  static Future<bool> consumePendingRecovery() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_pendingRecoveryKey) != true) return false;
      await prefs.remove(_pendingRecoveryKey);
      // Only a link that actually produced a session can set a new password;
      // an expired one leaves the user signed out and is not worth routing to.
      return Supabase.instance.client.auth.currentSession != null;
    } catch (_) {
      return false;
    }
  }

  static Future<void> clearPendingRecovery() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_pendingRecoveryKey);
    } catch (_) {}
  }

  /// Set a new password. Requires either a normal session or the short-lived
  /// recovery session created by the emailed link.
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(UserAttributes(password: newPassword));
    passwordRecoveryRequested.value = false;
    await clearPendingRecovery();
  }

  /// Re-send the sign-up confirmation email.
  Future<void> resendConfirmation(String email) async {
    await _client.auth.resend(type: OtpType.signup, email: email.trim());
  }

  Future<void> signOut() async {
    // Before the session goes, not after: removing a device token is an
    // authenticated call. Left behind, it would keep this phone receiving
    // another account's messages after somebody else signed in on it.
    await PushService.instance.unregister();
    await _client.auth.signOut();
    // Saved reads, chat copies and chat photos are per account already;
    // emptied anyway, for a shared phone. The listener's own switch may run
    // alongside this; both are idempotent.
    await SavedState.wipeAll();
    NotificationRepository.instance.clear();
    me.value = null;
    needsRoleSelection.value = false;
    pendingOAuthDisplayName = null;
    pendingSubscriptionRole = null;
    referralNotice.value = null;
    lastSyncReferral = null;
  }

  /// Create/update the caller's profile row. Idempotent — safe on every login.
  Future<void> syncProfile({
    String? displayName,
    String? role,
    String? phone,
    String? city,
  }) async {
    if (session == null) return;
    // A code parked before the account existed rides along: the server applies
    // it as the profile is created, the same way for every sign-in method.
    // On an established account the server refuses it (already referred, or
    // past the claim window) and the code is dropped.
    final parked = await pendingReferralCode();
    final res = await ApiClient.instance.post('/auth/sync', {
      if (displayName != null) 'display_name': displayName,
      if (role != null) 'role': role,
      if (phone != null) 'phone': phone,
      if (city != null) 'city': city,
      if (parked != null) 'referral_code': parked,
    });
    final verdict = res is Map ? SyncReferral.fromJson(res['referral']) : null;
    if (parked != null) {
      lastSyncReferral = verdict;
      // An API without referral support says nothing: keep the code for
      // redeemPendingReferral. Otherwise forget it unless it is worth retrying.
      if (verdict != null && (verdict.ok || verdict.isFinal)) {
        await clearPendingReferral();
      }
    }
  }

  /// Load profile + subscription + entitlements.
  ///
  /// Calls made while one is in flight share it (unless a write changed
  /// things since it started). Leaves [me] alone when the answer is the same
  /// as what is shown, and when the account changed mid-flight.
  Future<Me?> refreshMe() {
    if (session == null) {
      me.value = null;
      _meStamp = null;
      return Future.value(null);
    }
    return _meInflight.run(() async {
      final r = await ApiClient.instance.read('/me');
      if (!r.isCurrent) return me.value;
      final current = me.value;
      if (current != null && r.stamp == _meStamp) return current;
      final value = Me.fromJson((r.body as Map).cast<String, dynamic>());
      _meStamp = r.stamp;
      me.value = value;
      return value;
    });
  }

  final Inflight<Me?> _meInflight = Inflight<Me?>();
  String? _meStamp;

  /// [me] from the device, at launch, when nothing has loaded it yet.
  void restoreMe() {
    if (me.value != null) return;
    final s = ApiClient.instance.saved('/me');
    final body = s?.body;
    if (s == null || body is! Map) return;
    me.value = Me.fromJson(body.cast<String, dynamic>());
    _meStamp = s.stamp;
  }

  // ── Referral held over from sign-up ────────────────────────────────────────
  //
  // A referral can only be claimed once a session exists, but sign-up often
  // ends at "check your email" — the user leaves, confirms, and comes back to
  // the login screen, by which point an in-memory code is long gone. Parking it
  // in preferences is what makes the code someone typed at sign-up actually
  // count when they finally arrive.
  static const _kPendingReferral = 'pending_referral_code';

  Future<void> stashReferralCode(String code) async {
    final trimmed = code.trim().toUpperCase();
    if (trimmed.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kPendingReferral, trimmed);
    } catch (_) {
      // Storage unavailable — the referral is lost, but sign-up must not fail
      // over it.
    }
  }

  /// Forget the parked code once it has been claimed some other way (typed
  /// into the referral step), so it is not sent a second time.
  Future<void> clearPendingReferral() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_kPendingReferral);
    } catch (_) {}
  }

  /// The code parked on this device, if any — from the sign-up form or from
  /// an invite link (/r/<code>) opened before the account existed. The sign-up
  /// form shows it, so nobody types a code they arrived with.
  Future<String?> pendingReferralCode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_kPendingReferral);
      return (code == null || code.isEmpty) ? null : code;
    } catch (_) {
      return null;
    }
  }

  /// Redeem anything parked at sign-up. Safe to call on every launch: the
  /// server treats attribution as write-once, and the code is cleared whether
  /// it was accepted or rejected, so a bad code is not retried forever.
  ///
  /// Returns true when a parked code was consumed (accepted or refused), so a
  /// caller can skip asking for one it has already dealt with.
  Future<bool> redeemPendingReferral() async {
    if (session == null) return false;
    // Mid-onboarding for a social sign-up: the profile is deliberately not
    // created until a role is chosen, and the no_profile retry below would
    // create a roleless one — quietly turning a seller into a buyer before they
    // ever reach the subscription step. RoleSelectionScreen calls this the
    // moment it creates the profile instead.
    if (needsRoleSelection.value) return false;
    SharedPreferences prefs;
    String? code;
    try {
      prefs = await SharedPreferences.getInstance();
      code = prefs.getString(_kPendingReferral);
    } catch (_) {
      return false;
    }
    if (code == null || code.isEmpty) return false;

    var accepted = false;
    try {
      await ApiClient.instance.post('/referrals/apply', {'code': code});
      accepted = true;
    } on ApiException catch (e) {
      // The server reached a verdict. Anything other than "not ready yet" is
      // final — clear the code so this stops running on every launch.
      if (e.code == 'no_profile') {
        // /auth/sync has not created the profile yet. Keep the code: the sync
        // that creates the profile carries it and applies it there. Syncing
        // from here used to create the profile itself — with no role, racing
        // the sign-in handler that was about to create it with the right one.
        return false;
      } else if (e.code == 'already_referred') {
        accepted = true; // credited already: nothing left to ask
      }
    } catch (_) {
      // Offline, or the server is unhappy. Keep the code: discarding it here
      // would quietly cost the person who invited them their credit, which is
      // the one outcome this whole feature exists to prevent.
      return false;
    }
    await prefs.remove(_kPendingReferral);
    // The invite link already credited whoever sent it, so the "Have a
    // referral code?" step has nothing left to ask — and asking anyway ends in
    // "You have already used a referral code".
    if (accepted && referralNotice.value is ReferralNoticeAsk) {
      referralNotice.value = null;
    }
    return true;
  }

  /// Best-effort top-up of [me] when it is missing.
  ///
  /// The splash screen warms the profile at launch, but it swallows failures —
  /// so one offline moment or a token refresh landing mid-flight leaves `me`
  /// null for the whole session. Everything gated on a role then quietly
  /// disappears, and a verified company loses its dashboard until it happens to
  /// pull-to-refresh. Screens that depend on the profile call this on entry so
  /// the state repairs itself; it is a no-op once the profile is loaded.
  Future<void> ensureMe() async {
    if (session == null || me.value != null) return;
    try {
      await refreshMe();
    } catch (_) {
      // Still offline — leave `me` as-is; the next screen entry retries.
    }
  }

  Future<Profile?> updateProfile(Map<String, dynamic> fields) async {
    final json =
        await ApiClient.instance.patch('/me', fields) as Map<String, dynamic>;
    await refreshMe();
    final p = (json['profile'] as Map?)?.cast<String, dynamic>();
    return p == null ? null : Profile.fromJson(p);
  }
}

/// The user closed the account sheet. Not an error, and not a reason to open a
/// browser at them instead.
/// What a press of "Continue with Google" ended up doing.
///
/// A bool could not tell the caller which of these happened, and the three
/// outcomes want three different things from the screen: [session] holds the
/// spinner until the session resolves and routes away, [browserOpened] releases
/// it because the user is no longer looking at the app, and [cancelled] releases
/// it silently — a person who backed out of the sheet does not need to be told
/// that they backed out of the sheet.
enum GoogleAuthOutcome { session, browserOpened, cancelled, failed }

class _GoogleCancelled implements Exception {
  const _GoogleCancelled();
}

/// What /auth/sync said about the referral code sent with it.
class SyncReferral {
  final bool ok;
  final String? referrerName;
  final String? reason;

  /// False only for "not ready yet" refusals worth retrying.
  final bool isFinal;

  /// Whether the account may still enter a code by hand.
  final bool canStillClaim;

  const SyncReferral({
    required this.ok,
    this.referrerName,
    this.reason,
    this.isFinal = true,
    this.canStillClaim = false,
  });

  static SyncReferral? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final claim = raw['claim'];
    return SyncReferral(
      ok: raw['ok'] == true,
      referrerName: raw['referrer_name'] as String?,
      reason: raw['reason'] as String?,
      isFinal: raw['final'] != false,
      canStillClaim: claim is Map && claim['eligible'] == true,
    );
  }
}

/// A one-off message for a just-created account. See
/// [AuthService.referralNotice].
sealed class ReferralNotice {
  const ReferralNotice();
  const factory ReferralNotice.invited(String? referrerName) = ReferralNoticeInvited;
  const factory ReferralNotice.askForCode() = ReferralNoticeAsk;
}

class ReferralNoticeInvited extends ReferralNotice {
  final String? referrerName;
  const ReferralNoticeInvited(this.referrerName);
}

class ReferralNoticeAsk extends ReferralNotice {
  const ReferralNoticeAsk();
}
