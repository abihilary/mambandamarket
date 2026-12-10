import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Follow your device language'**
  String get languageSystemSubtitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get navPublish;

  /// No description provided for @navMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get accountTitle;

  /// No description provided for @emailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Email not confirmed'**
  String get emailNotConfirmed;

  /// No description provided for @emailNotConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm your address to secure your account.'**
  String get emailNotConfirmedBody;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @confirmationEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Confirmation email sent.'**
  String get confirmationEmailSent;

  /// No description provided for @planLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan: {plan}'**
  String planLabel(Object plan);

  /// No description provided for @freePlan.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get freePlan;

  /// No description provided for @listingsUnlimited.
  ///
  /// In en, this message translates to:
  /// **'{count} active · unlimited listings'**
  String listingsUnlimited(int count);

  /// No description provided for @listingsUsed.
  ///
  /// In en, this message translates to:
  /// **'{count} of {limit} listings used'**
  String listingsUsed(int count, int limit);

  /// No description provided for @sellerProgress.
  ///
  /// In en, this message translates to:
  /// **'Seller progress'**
  String get sellerProgress;

  /// No description provided for @listingsPublished.
  ///
  /// In en, this message translates to:
  /// **'Listings published'**
  String get listingsPublished;

  /// No description provided for @statTotalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total earnings'**
  String get statTotalEarnings;

  /// No description provided for @statActiveListings.
  ///
  /// In en, this message translates to:
  /// **'Active listings'**
  String get statActiveListings;

  /// No description provided for @statMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get statMessages;

  /// No description provided for @changePlan.
  ///
  /// In en, this message translates to:
  /// **'Change plan'**
  String get changePlan;

  /// No description provided for @businessDashboard.
  ///
  /// In en, this message translates to:
  /// **'Business dashboard'**
  String get businessDashboard;

  /// No description provided for @sellerSpace.
  ///
  /// In en, this message translates to:
  /// **'Seller area'**
  String get sellerSpace;

  /// No description provided for @sellerSpaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What you have posted, and what it earned'**
  String get sellerSpaceSubtitle;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Settings & privacy'**
  String get settingsPrivacy;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutConfirmTitle;

  /// No description provided for @logOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to sign in again to publish, buy or message anyone.'**
  String get logOutConfirmBody;

  /// No description provided for @logOutConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Stay signed in'**
  String get logOutConfirmCancel;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Market.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything you need, right in your community.'**
  String get welcomeSubtitle;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your listings and messages'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @forgotPasswordQuestion.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordQuestion;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get orDivider;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountYet;

  /// No description provided for @signUpLink.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpLink;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @passwordMin6.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get passwordMin6;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get signInFailed;

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start Google sign-in.'**
  String get googleSignInFailed;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpTitle;

  /// No description provided for @joinMambanda.
  ///
  /// In en, this message translates to:
  /// **'Join Mambanda Market'**
  String get joinMambanda;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterName;

  /// No description provided for @passwordMin8.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordMin8;

  /// No description provided for @confirmEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get confirmEmailTitle;

  /// No description provided for @confirmEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a confirmation link to {email}. Open it, then log in to finish setting up your account.'**
  String confirmEmailBody(Object email);

  /// No description provided for @resendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get resendEmail;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @goToLogin.
  ///
  /// In en, this message translates to:
  /// **'Go to login'**
  String get goToLogin;

  /// No description provided for @signUpRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many sign-up emails right now. Please try again in a while.'**
  String get signUpRateLimited;

  /// No description provided for @signUpFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the account. Please try again.'**
  String get signUpFailed;

  /// No description provided for @confirmationResent.
  ///
  /// In en, this message translates to:
  /// **'Confirmation email resent.'**
  String get confirmationResent;

  /// No description provided for @resendRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Please wait a moment before requesting another email.'**
  String get resendRateLimited;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordTitle;

  /// No description provided for @forgotPasswordHeading.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordHeading;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we will send you a link to set a new one.'**
  String get forgotPasswordBody;

  /// No description provided for @sendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get sendLink;

  /// No description provided for @checkEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkEmailTitle;

  /// No description provided for @checkEmailBody.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, we sent a link to reset your password. The link expires after a short while.'**
  String checkEmailBody(Object email);

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @useAnotherEmail.
  ///
  /// In en, this message translates to:
  /// **'Use another address'**
  String get useAnotherEmail;

  /// No description provided for @sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Please try again.'**
  String get sendFailed;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts right now. Please try again shortly.'**
  String get tooManyAttempts;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordTitle;

  /// No description provided for @chooseNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get chooseNewPassword;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get passwordsDontMatch;

  /// No description provided for @updateButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateButton;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get passwordUpdated;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed.'**
  String get updateFailed;

  /// No description provided for @resetLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'That reset link has expired. Request a new one.'**
  String get resetLinkExpired;

  /// No description provided for @searchHintRegion.
  ///
  /// In en, this message translates to:
  /// **'Search in {location}'**
  String searchHintRegion(Object location);

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Gallery ({category})'**
  String galleryTitle(Object category);

  /// No description provided for @recommendedForYou.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get recommendedForYou;

  /// No description provided for @wholeRegion.
  ///
  /// In en, this message translates to:
  /// **'your area'**
  String get wholeRegion;

  /// No description provided for @regionWithRadius.
  ///
  /// In en, this message translates to:
  /// **'{city} (+{radius} km)'**
  String regionWithRadius(Object city, int radius);

  /// No description provided for @nothingFoundFor.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for \"{query}\"'**
  String nothingFoundFor(Object query);

  /// No description provided for @noListingsIn.
  ///
  /// In en, this message translates to:
  /// **'No listings in \"{category}\"'**
  String noListingsIn(Object category);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No connection reached the marketplace. Also shown on Favourites when nothing is saved on the phone and the first load failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the marketplace. Check your connection.'**
  String get connectionError;

  /// Shown when someone tries to post, send, save or delete something with no connection. Reads still show saved content.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline, so nothing was changed. Try again when you\'re connected.'**
  String get offlineChangeNotSaved;

  /// One quiet row above a screen that is showing content saved on the phone because there is no connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Showing what\'s saved on this device.'**
  String get savedCopyNote;

  /// One quiet row above a screen that is showing content saved on the phone because the server could not answer (an error page, a gateway error, public Wi-Fi sign-in).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh right now. Showing what\'s saved on this device.'**
  String get savedCopyServerNote;

  /// Under the saved-copy note on an order shown from the phone: why Pay, Confirm and Cancel are switched off.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to pay, confirm or cancel.'**
  String get savedCopyActionsOff;

  /// Shown on a listing the server says was sold, removed or deleted, in place of Chat and Buy.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available.'**
  String get listingGone;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The marketplace is taking too long to answer. Please try again.'**
  String get errorTimeout;

  /// The server could not answer (a 5xx). Also the error shown when a search fails.
  ///
  /// In en, this message translates to:
  /// **'The marketplace is having trouble right now. Please try again in a moment.'**
  String get errorServer;

  /// No description provided for @errorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'We got an unexpected reply. If you\'re on public Wi-Fi, you may need to sign in to it first.'**
  String get errorBadResponse;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong loading this. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @errorReference.
  ///
  /// In en, this message translates to:
  /// **'Ref: {ref}'**
  String errorReference(String ref);

  /// No description provided for @favoriteSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save listings.'**
  String get favoriteSignInRequired;

  /// No description provided for @favoriteUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your favorites.'**
  String get favoriteUpdateFailed;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'My favorites'**
  String get favoritesTitle;

  /// No description provided for @signInToSeeFavorites.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your favorites.'**
  String get signInToSeeFavorites;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet.'**
  String get noFavoritesYet;

  /// No description provided for @favoritesOtherCategory.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get favoritesOtherCategory;

  /// No description provided for @messagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages & Chats'**
  String get messagesTitle;

  /// No description provided for @noChatsYet.
  ///
  /// In en, this message translates to:
  /// **'No active chats yet.'**
  String get noChatsYet;

  /// No description provided for @signInToSeeMessages.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your messages.'**
  String get signInToSeeMessages;

  /// The inbox could not refresh; shown as a SnackBar after a pull when the saved list stays on screen.
  ///
  /// In en, this message translates to:
  /// **'Could not load your messages.'**
  String get couldNotLoadMessages;

  /// No description provided for @messagesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search messages'**
  String get messagesSearchHint;

  /// No description provided for @messagesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get messagesFilterAll;

  /// No description provided for @messagesFilterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get messagesFilterUnread;

  /// No description provided for @messagesNoUnread.
  ///
  /// In en, this message translates to:
  /// **'Nothing unread.'**
  String get messagesNoUnread;

  /// No description provided for @messagesNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No conversation matches your search.'**
  String get messagesNoMatches;

  /// No description provided for @chatUnknownUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get chatUnknownUser;

  /// No description provided for @chatUnknownListing.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get chatUnknownListing;

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get timeJustNow;

  /// No description provided for @timeMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String timeMinutesShort(Object count);

  /// No description provided for @timeHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String timeHoursShort(Object count);

  /// No description provided for @timeDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String timeDaysShort(Object count);

  /// No description provided for @bizDashTitle.
  ///
  /// In en, this message translates to:
  /// **'Store Dashboard'**
  String get bizDashTitle;

  /// No description provided for @bizDashGoToHomeFeed.
  ///
  /// In en, this message translates to:
  /// **'Go to Home Feed'**
  String get bizDashGoToHomeFeed;

  /// No description provided for @bizDashAddNewItem.
  ///
  /// In en, this message translates to:
  /// **'Add New Item'**
  String get bizDashAddNewItem;

  /// No description provided for @bizDashPerformanceOverview.
  ///
  /// In en, this message translates to:
  /// **'Performance Overview'**
  String get bizDashPerformanceOverview;

  /// No description provided for @bizDashActiveListings.
  ///
  /// In en, this message translates to:
  /// **'Active Listings ({count})'**
  String bizDashActiveListings(Object count);

  /// No description provided for @bizDashFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get bizDashFilterAll;

  /// No description provided for @bizDashFilterInStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get bizDashFilterInStock;

  /// No description provided for @bizDashFilterOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get bizDashFilterOutOfStock;

  /// No description provided for @bizDashTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get bizDashTryAgain;

  /// No description provided for @bizDashSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your store.'**
  String get bizDashSignInPrompt;

  /// No description provided for @bizDashLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your inventory. Check your connection.'**
  String get bizDashLoadError;

  /// No description provided for @bizDashNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items in your inventory yet.'**
  String get bizDashNoItems;

  /// No description provided for @bizDashNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{filter}\".'**
  String bizDashNoMatch(Object filter);

  /// No description provided for @bizDashYourStore.
  ///
  /// In en, this message translates to:
  /// **'Your store'**
  String get bizDashYourStore;

  /// No description provided for @bizDashSetupStorefront.
  ///
  /// In en, this message translates to:
  /// **'Set up your storefront'**
  String get bizDashSetupStorefront;

  /// No description provided for @bizDashVerifiedMerchant.
  ///
  /// In en, this message translates to:
  /// **'Verified Merchant • '**
  String get bizDashVerifiedMerchant;

  /// No description provided for @bizDashReviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} review} other{{count} reviews}}'**
  String bizDashReviewsCount(num count);

  /// No description provided for @bizDashGoToHomeMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Go to Home Marketplace'**
  String get bizDashGoToHomeMarketplace;

  /// No description provided for @bizDashEditStore.
  ///
  /// In en, this message translates to:
  /// **'Edit Store'**
  String get bizDashEditStore;

  /// No description provided for @bizDashTotalRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Revenue'**
  String get bizDashTotalRevenue;

  /// No description provided for @bizDashItemsSold.
  ///
  /// In en, this message translates to:
  /// **'Items Sold'**
  String get bizDashItemsSold;

  /// No description provided for @bizDashUnitsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Units'**
  String bizDashUnitsCount(Object count);

  /// No description provided for @bizDashStoreVisits.
  ///
  /// In en, this message translates to:
  /// **'Store Visits'**
  String get bizDashStoreVisits;

  /// No description provided for @bizDashInquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get bizDashInquiries;

  /// No description provided for @bizDashImagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image} other{{count} images}}'**
  String bizDashImagesCount(int count);

  /// No description provided for @bizDashGeneralCategory.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get bizDashGeneralCategory;

  /// No description provided for @bizDashQty.
  ///
  /// In en, this message translates to:
  /// **'• Qty: {count}'**
  String bizDashQty(Object count);

  /// No description provided for @bizDashGuarantee.
  ///
  /// In en, this message translates to:
  /// **'Guarantee'**
  String get bizDashGuarantee;

  /// No description provided for @bizDashEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get bizDashEditItem;

  /// No description provided for @bizDashDeleteItem.
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get bizDashDeleteItem;

  /// No description provided for @bizDashDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Listing'**
  String get bizDashDeleteTitle;

  /// No description provided for @bizDashDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String bizDashDeleteConfirm(Object title);

  /// No description provided for @bizDashCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get bizDashCancel;

  /// No description provided for @bizDashDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bizDashDelete;

  /// No description provided for @bizDashListingCreated.
  ///
  /// In en, this message translates to:
  /// **'Listing created successfully!'**
  String get bizDashListingCreated;

  /// No description provided for @bizDashItemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Item updated successfully!'**
  String get bizDashItemUpdated;

  /// No description provided for @bizDashItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item deleted successfully'**
  String get bizDashItemDeleted;

  /// No description provided for @chatDefaultUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get chatDefaultUser;

  /// No description provided for @chatDefaultListing.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get chatDefaultListing;

  /// A conversation could not be opened: it no longer exists, or nothing is saved on the phone and the load failed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this conversation.'**
  String get chatLoadError;

  /// No description provided for @chatTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get chatTryAgain;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Say hello to start the conversation.'**
  String get chatEmpty;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get chatInputHint;

  /// No description provided for @chatAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get chatAttach;

  /// No description provided for @chatShipAction.
  ///
  /// In en, this message translates to:
  /// **'Ship'**
  String get chatShipAction;

  /// No description provided for @chatShipPrompt.
  ///
  /// In en, this message translates to:
  /// **'Ship this to me'**
  String get chatShipPrompt;

  /// No description provided for @chatShipPromptGeneric.
  ///
  /// In en, this message translates to:
  /// **'Ask us to ship something'**
  String get chatShipPromptGeneric;

  /// No description provided for @chatShipDismiss.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get chatShipDismiss;

  /// No description provided for @chatAttachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo library'**
  String get chatAttachPhoto;

  /// No description provided for @chatAttachCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get chatAttachCamera;

  /// No description provided for @chatAttachDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get chatAttachDocument;

  /// No description provided for @chatAttachCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get chatAttachCancel;

  /// No description provided for @chatSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Not sent. Tap to retry.'**
  String get chatSendFailed;

  /// No description provided for @chatUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send that file.'**
  String get chatUploadFailed;

  /// No description provided for @chatFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Files must be under {limit} MB.'**
  String chatFileTooLarge(int limit);

  /// No description provided for @chatOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this file.'**
  String get chatOpenFailed;

  /// No description provided for @chatAttachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get chatAttachmentLabel;

  /// No description provided for @createEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get createEditItem;

  /// No description provided for @createAddNewItem.
  ///
  /// In en, this message translates to:
  /// **'Add New Item'**
  String get createAddNewItem;

  /// No description provided for @createProductImages.
  ///
  /// In en, this message translates to:
  /// **'Product Images'**
  String get createProductImages;

  /// No description provided for @createAddMedia.
  ///
  /// In en, this message translates to:
  /// **'Add Media'**
  String get createAddMedia;

  /// No description provided for @createTakePhotoWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo with Camera'**
  String get createTakePhotoWithCamera;

  /// No description provided for @createChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get createChooseFromGallery;

  /// No description provided for @createSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get createSelectCategory;

  /// No description provided for @createLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get createLoading;

  /// No description provided for @createPleaseChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Please choose a category'**
  String get createPleaseChooseCategory;

  /// No description provided for @createPleaseChooseACategory.
  ///
  /// In en, this message translates to:
  /// **'Please choose a category.'**
  String get createPleaseChooseACategory;

  /// No description provided for @categoryPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get categoryPickerTitle;

  /// No description provided for @categoryPickerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get categoryPickerSearch;

  /// No description provided for @categoryPickerAllIn.
  ///
  /// In en, this message translates to:
  /// **'Everything in {name}'**
  String categoryPickerAllIn(Object name);

  /// No description provided for @categoryPickerCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subcategory} other{{count} subcategories}}'**
  String categoryPickerCount(int count);

  /// No description provided for @categoryPickerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No category matches that.'**
  String get categoryPickerNoMatch;

  /// No description provided for @createListingLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get createListingLocation;

  /// No description provided for @createListingLocationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Akwa, Douala'**
  String get createListingLocationHint;

  /// No description provided for @createListingLocationHelp.
  ///
  /// In en, this message translates to:
  /// **'Where buyers can meet you or collect the item.'**
  String get createListingLocationHelp;

  /// No description provided for @createListingLocationTooLong.
  ///
  /// In en, this message translates to:
  /// **'Location is too long (120 characters max).'**
  String get createListingLocationTooLong;

  /// No description provided for @createListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing Title'**
  String get createListingTitle;

  /// No description provided for @createPleaseEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get createPleaseEnterTitle;

  /// No description provided for @createDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get createDescription;

  /// No description provided for @createDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What it is, what condition it is in, what is included.'**
  String get createDescriptionHint;

  /// No description provided for @createDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional, but items with a description sell faster.'**
  String get createDescriptionOptional;

  /// No description provided for @createPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price (FCFA)'**
  String get createPriceLabel;

  /// No description provided for @createEnterPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter price'**
  String get createEnterPrice;

  /// No description provided for @createInvalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Invalid price'**
  String get createInvalidPrice;

  /// No description provided for @createQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get createQuantity;

  /// No description provided for @createEnterQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get createEnterQuantity;

  /// No description provided for @createMinQuantity.
  ///
  /// In en, this message translates to:
  /// **'Min 1'**
  String get createMinQuantity;

  /// No description provided for @createCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get createCondition;

  /// No description provided for @createConditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get createConditionNew;

  /// No description provided for @createConditionLikeNew.
  ///
  /// In en, this message translates to:
  /// **'Like New'**
  String get createConditionLikeNew;

  /// No description provided for @createConditionUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get createConditionUsed;

  /// No description provided for @createConditionRefurbished.
  ///
  /// In en, this message translates to:
  /// **'Refurbished'**
  String get createConditionRefurbished;

  /// No description provided for @createIncludesGuarantee.
  ///
  /// In en, this message translates to:
  /// **'Includes Guarantee / Warranty'**
  String get createIncludesGuarantee;

  /// No description provided for @createSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get createSaveChanges;

  /// No description provided for @createPublishItem.
  ///
  /// In en, this message translates to:
  /// **'Publish Item'**
  String get createPublishItem;

  /// No description provided for @createListingLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Listing limit reached'**
  String get createListingLimitReached;

  /// No description provided for @createNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get createNotNow;

  /// No description provided for @createUpgradePlan.
  ///
  /// In en, this message translates to:
  /// **'Upgrade plan'**
  String get createUpgradePlan;

  /// No description provided for @createSelectAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one image.'**
  String get createSelectAtLeastOneImage;

  /// No description provided for @createListingPublished.
  ///
  /// In en, this message translates to:
  /// **'Listing published.'**
  String get createListingPublished;

  /// No description provided for @createListingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Changes saved.'**
  String get createListingUpdated;

  /// No description provided for @createCouldNotSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Could not save your changes. Check your connection.'**
  String get createCouldNotSaveChanges;

  /// No description provided for @createCouldNotLoadImages.
  ///
  /// In en, this message translates to:
  /// **'Could not load this item\'s photos, so they cannot be changed here.'**
  String get createCouldNotLoadImages;

  /// No description provided for @createSignInToPublish.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to publish a listing.'**
  String get createSignInToPublish;

  /// No description provided for @createCouldNotPublish.
  ///
  /// In en, this message translates to:
  /// **'Could not publish. Check your connection.'**
  String get createCouldNotPublish;

  /// No description provided for @createCouldNotLoadCategories.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories.'**
  String get createCouldNotLoadCategories;

  /// No description provided for @createFailedToCapturePhoto.
  ///
  /// In en, this message translates to:
  /// **'Failed to capture photo: {error}'**
  String createFailedToCapturePhoto(Object error);

  /// No description provided for @createFailedToPickImages.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick images: {error}'**
  String createFailedToPickImages(Object error);

  /// No description provided for @detailSignInToSave.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save items.'**
  String get detailSignInToSave;

  /// No description provided for @detailSignInToMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign in to message the seller.'**
  String get detailSignInToMessage;

  /// No description provided for @referralTitle.
  ///
  /// In en, this message translates to:
  /// **'Referral code'**
  String get referralTitle;

  /// No description provided for @referralSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get referralSkip;

  /// No description provided for @referralSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get referralSkipForNow;

  /// No description provided for @detailSoldBy.
  ///
  /// In en, this message translates to:
  /// **'Sold by'**
  String get detailSoldBy;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedBadge;

  /// No description provided for @avatarFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get avatarFromGallery;

  /// No description provided for @avatarFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get avatarFromCamera;

  /// No description provided for @avatarCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get avatarCancel;

  /// No description provided for @avatarUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your picture. Please try again.'**
  String get avatarUploadFailed;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileTitle;

  /// No description provided for @editProfileSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get editProfileSave;

  /// No description provided for @editProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get editProfileSaved;

  /// No description provided for @editProfileFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your profile. Please try again.'**
  String get editProfileFailed;

  /// No description provided for @editProfilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get editProfilePhone;

  /// No description provided for @editProfilePhoneHelper.
  ///
  /// In en, this message translates to:
  /// **'Shown only to businesses you order from.'**
  String get editProfilePhoneHelper;

  /// No description provided for @editProfileCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get editProfileCity;

  /// No description provided for @editProfileBio.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get editProfileBio;

  /// No description provided for @accountEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get accountEditProfile;

  /// No description provided for @profileFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileFallbackName;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this profile.'**
  String get profileLoadFailed;

  /// No description provided for @profileRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get profileRetry;

  /// No description provided for @profileRoleBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get profileRoleBuyer;

  /// No description provided for @profileRoleSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get profileRoleSeller;

  /// No description provided for @profileRoleCompany.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get profileRoleCompany;

  /// No description provided for @profileRatingCount.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String profileRatingCount(int count);

  /// No description provided for @profileShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Shop ({count})'**
  String profileShopTitle(int count);

  /// No description provided for @profileShopEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing listed right now.'**
  String get profileShopEmpty;

  /// No description provided for @profileViewSeller.
  ///
  /// In en, this message translates to:
  /// **'View seller'**
  String get profileViewSeller;

  /// No description provided for @referralContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get referralContinue;

  /// No description provided for @referralBodyLater.
  ///
  /// In en, this message translates to:
  /// **'Enter the code of the friend who invited you. It can only be used once.'**
  String get referralBodyLater;

  /// No description provided for @inviteEnterFriendsCode.
  ///
  /// In en, this message translates to:
  /// **'Invited by a friend? Enter their code'**
  String get inviteEnterFriendsCode;

  /// No description provided for @inviteFriendsCodeSaved.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your friend has been credited.'**
  String get inviteFriendsCodeSaved;

  /// No description provided for @referralHeading.
  ///
  /// In en, this message translates to:
  /// **'Have a referral code?'**
  String get referralHeading;

  /// No description provided for @referralBody.
  ///
  /// In en, this message translates to:
  /// **'If a friend invited you, enter their code below. You can skip this and add it later from Invite friends.'**
  String get referralBody;

  /// No description provided for @referralCodeOptional.
  ///
  /// In en, this message translates to:
  /// **'Referral code (optional)'**
  String get referralCodeOptional;

  /// No description provided for @referralCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get referralCodeHint;

  /// No description provided for @inviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteFriends;

  /// No description provided for @inviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteTitle;

  /// No description provided for @inviteYourCode.
  ///
  /// In en, this message translates to:
  /// **'Your code'**
  String get inviteYourCode;

  /// No description provided for @inviteExplainer.
  ///
  /// In en, this message translates to:
  /// **'Share your link. When a friend signs up with it, the referral counts straight away.'**
  String get inviteExplainer;

  /// No description provided for @inviteCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get inviteCopy;

  /// No description provided for @inviteCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get inviteCopied;

  /// No description provided for @inviteShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get inviteShare;

  /// No description provided for @inviteShareText.
  ///
  /// In en, this message translates to:
  /// **'Join me on Mambanda Market. My code {code} is already in this link: {link}'**
  String inviteShareText(String code, String link);

  /// No description provided for @inviteInvited.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get inviteInvited;

  /// No description provided for @inviteQualified.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get inviteQualified;

  /// No description provided for @inviteRewarded.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get inviteRewarded;

  /// No description provided for @inviteNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No invites yet.'**
  String get inviteNoneYet;

  /// No description provided for @inviteLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your referrals.'**
  String get inviteLoadError;

  /// No description provided for @referralInvitedBy.
  ///
  /// In en, this message translates to:
  /// **'Invited by {name}'**
  String referralInvitedBy(String name);

  /// No description provided for @inviteReferredBy.
  ///
  /// In en, this message translates to:
  /// **'You joined with a friend’s code.'**
  String get inviteReferredBy;

  /// No description provided for @inviteMilestone.
  ///
  /// In en, this message translates to:
  /// **'Bonus: {amount} when you reach {count} referrals.'**
  String inviteMilestone(Object amount, Object count);

  /// No description provided for @inviteCommission.
  ///
  /// In en, this message translates to:
  /// **'Plus {percent}% of every subscription payment your friends make.'**
  String inviteCommission(Object percent);

  /// No description provided for @inviteCommissionMonths.
  ///
  /// In en, this message translates to:
  /// **'Plus {percent}% of your friends\' subscription payments for their first {months} months.'**
  String inviteCommissionMonths(Object percent, Object months);

  /// No description provided for @inviteEarnedTotal.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get inviteEarnedTotal;

  /// No description provided for @inviteHistory.
  ///
  /// In en, this message translates to:
  /// **'Your referrals'**
  String get inviteHistory;

  /// No description provided for @inviteJoinedOn.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String inviteJoinedOn(Object date);

  /// No description provided for @inviteSomeone.
  ///
  /// In en, this message translates to:
  /// **'A friend'**
  String get inviteSomeone;

  /// No description provided for @inviteUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid yet'**
  String get inviteUnpaid;

  /// No description provided for @safetyNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety & Payment Notice'**
  String get safetyNoticeTitle;

  /// No description provided for @safetyNoticeIntro.
  ///
  /// In en, this message translates to:
  /// **'Please keep your transaction safe by adhering to the following rules:'**
  String get safetyNoticeIntro;

  /// No description provided for @safetyOnSiteTitle.
  ///
  /// In en, this message translates to:
  /// **'On-Site Transaction'**
  String get safetyOnSiteTitle;

  /// No description provided for @safetyOnSiteBody.
  ///
  /// In en, this message translates to:
  /// **'Payment and item inspection should be completed on-site during delivery.'**
  String get safetyOnSiteBody;

  /// No description provided for @safetySecureLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet in Secure Locations'**
  String get safetySecureLocationTitle;

  /// No description provided for @safetySecureLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Always arrange meetings in well-lit, public, and secure locations.'**
  String get safetySecureLocationBody;

  /// No description provided for @safetyDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform Disclaimer'**
  String get safetyDisclaimerTitle;

  /// No description provided for @safetyDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'The platform is not liable for advance payments or agreements made independently between parties.'**
  String get safetyDisclaimerBody;

  /// No description provided for @safetyDontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this again'**
  String get safetyDontShowAgain;

  /// No description provided for @safetyCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get safetyCancel;

  /// No description provided for @safetyProceedToChat.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Chat'**
  String get safetyProceedToChat;

  /// No description provided for @detailOwnListing.
  ///
  /// In en, this message translates to:
  /// **'This is your own listing.'**
  String get detailOwnListing;

  /// No description provided for @detailConditionFallback.
  ///
  /// In en, this message translates to:
  /// **'Local pickup only'**
  String get detailConditionFallback;

  /// No description provided for @detailViews.
  ///
  /// In en, this message translates to:
  /// **'{count} views'**
  String detailViews(Object count);

  /// No description provided for @detailDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailDetails;

  /// No description provided for @detailNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description provided.'**
  String get detailNoDescription;

  /// No description provided for @detailRelated.
  ///
  /// In en, this message translates to:
  /// **'Similar listings'**
  String get detailRelated;

  /// No description provided for @detailMessageSeller.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get detailMessageSeller;

  /// No description provided for @detailPostedMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String detailPostedMinutes(Object count);

  /// No description provided for @detailPostedHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String detailPostedHours(Object count);

  /// No description provided for @detailPostedDays.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String detailPostedDays(Object count);

  /// No description provided for @onbBizTitle.
  ///
  /// In en, this message translates to:
  /// **'Store Profile Setup'**
  String get onbBizTitle;

  /// No description provided for @onbBizTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo with Camera'**
  String get onbBizTakePhoto;

  /// No description provided for @onbBizChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get onbBizChooseFromGallery;

  /// No description provided for @onbBizSelectBanner.
  ///
  /// In en, this message translates to:
  /// **'Select Store Banner'**
  String get onbBizSelectBanner;

  /// No description provided for @onbBizSelectLogo.
  ///
  /// In en, this message translates to:
  /// **'Select Store Logo'**
  String get onbBizSelectLogo;

  /// No description provided for @onbBizBannerPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to select banner image: {error}'**
  String onbBizBannerPickFailed(Object error);

  /// No description provided for @onbBizAvatarPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to select avatar image: {error}'**
  String onbBizAvatarPickFailed(Object error);

  /// No description provided for @onbBizUploadBanner.
  ///
  /// In en, this message translates to:
  /// **'Upload Store Banner'**
  String get onbBizUploadBanner;

  /// No description provided for @onbBizChangeBanner.
  ///
  /// In en, this message translates to:
  /// **'Change Banner'**
  String get onbBizChangeBanner;

  /// No description provided for @onbBizShopNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop Name*'**
  String get onbBizShopNameLabel;

  /// No description provided for @onbBizShopNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Shop name required'**
  String get onbBizShopNameRequired;

  /// No description provided for @onbBizShopLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop Location*'**
  String get onbBizShopLocationLabel;

  /// No description provided for @onbBizShopLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Shop location required'**
  String get onbBizShopLocationRequired;

  /// No description provided for @onbBizShopDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop Description*'**
  String get onbBizShopDescriptionLabel;

  /// No description provided for @onbBizShopDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Tell customers about your products and services...'**
  String get onbBizShopDescriptionHint;

  /// No description provided for @onbBizDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Description required'**
  String get onbBizDescriptionRequired;

  /// No description provided for @onbBizSupportPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Business Support Phone*'**
  String get onbBizSupportPhoneLabel;

  /// No description provided for @onbBizPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone required'**
  String get onbBizPhoneRequired;

  /// No description provided for @onbBizSaved.
  ///
  /// In en, this message translates to:
  /// **'Storefront saved.'**
  String get onbBizSaved;

  /// No description provided for @onbBizSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your storefront. Please try again.'**
  String get onbBizSaveFailed;

  /// No description provided for @onbBizSaveContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue to Dashboard'**
  String get onbBizSaveContinue;

  /// No description provided for @onbIndChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get onbIndChooseFromGallery;

  /// No description provided for @onbIndTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get onbIndTakePhoto;

  /// No description provided for @onbIndRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get onbIndRemovePhoto;

  /// No description provided for @onbIndImagePickFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String onbIndImagePickFailed(Object error);

  /// No description provided for @onbIndSubmissionFailed.
  ///
  /// In en, this message translates to:
  /// **'Submission failed: {error}'**
  String onbIndSubmissionFailed(Object error);

  /// No description provided for @onbIndAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Setup Seller Profile'**
  String get onbIndAppBarTitle;

  /// No description provided for @onbIndHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Become an Individual Seller'**
  String get onbIndHeaderTitle;

  /// No description provided for @onbIndHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your personal seller profile to start listing pre-loved items and connecting with local buyers.'**
  String get onbIndHeaderSubtitle;

  /// No description provided for @onbIndNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name / Display Name *'**
  String get onbIndNameLabel;

  /// No description provided for @onbIndNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Jane Doe'**
  String get onbIndNameHint;

  /// No description provided for @onbIndNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get onbIndNameRequired;

  /// No description provided for @onbIndNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get onbIndNameTooShort;

  /// No description provided for @onbIndPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number *'**
  String get onbIndPhoneLabel;

  /// No description provided for @onbIndPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'+1 234 567 8900'**
  String get onbIndPhoneHint;

  /// No description provided for @onbIndPhoneHelper.
  ///
  /// In en, this message translates to:
  /// **'For buyer communication and verification'**
  String get onbIndPhoneHelper;

  /// No description provided for @onbIndPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get onbIndPhoneRequired;

  /// No description provided for @onbIndPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get onbIndPhoneInvalid;

  /// No description provided for @onbIndBioLabel.
  ///
  /// In en, this message translates to:
  /// **'Short Bio (Optional)'**
  String get onbIndBioLabel;

  /// No description provided for @onbIndBioHint.
  ///
  /// In en, this message translates to:
  /// **'Tell buyers a bit about what you sell (e.g., \"Clearing out tech gadgets & outdoor gear in good condition!\")'**
  String get onbIndBioHint;

  /// No description provided for @onbIndInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Individual seller accounts are meant for private, non-commercial sales. You can upgrade to a business tier anytime later.'**
  String get onbIndInfoBanner;

  /// No description provided for @onbIndSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile & Open Hub'**
  String get onbIndSubmitButton;

  /// No description provided for @roleUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update your account type.'**
  String get roleUpdateError;

  /// No description provided for @roleAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Account Type'**
  String get roleAppBarTitle;

  /// No description provided for @roleHeading.
  ///
  /// In en, this message translates to:
  /// **'How will you use the platform?'**
  String get roleHeading;

  /// No description provided for @roleSubheading.
  ///
  /// In en, this message translates to:
  /// **'You can update your tier or subscribe anytime later in settings.'**
  String get roleSubheading;

  /// No description provided for @roleBuyerTitle.
  ///
  /// In en, this message translates to:
  /// **'Buyer (Individual)'**
  String get roleBuyerTitle;

  /// No description provided for @roleBuyerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse items, chat with sellers, save favorites.'**
  String get roleBuyerSubtitle;

  /// No description provided for @roleBadgeFree.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get roleBadgeFree;

  /// No description provided for @roleBuyerSellerTitle.
  ///
  /// In en, this message translates to:
  /// **'Buyer + Seller (Individual)'**
  String get roleBuyerSellerTitle;

  /// No description provided for @roleBuyerSellerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Post & manage items in your personal seller dashboard.'**
  String get roleBuyerSellerSubtitle;

  /// No description provided for @roleBadgeSubscription.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION'**
  String get roleBadgeSubscription;

  /// No description provided for @roleBusinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Store'**
  String get roleBusinessTitle;

  /// No description provided for @roleBusinessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Branded storefront, custom banner/logo & store features.'**
  String get roleBusinessSubtitle;

  /// No description provided for @roleBadgeBusiness.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS TIER'**
  String get roleBadgeBusiness;

  /// No description provided for @roleContinueFree.
  ///
  /// In en, this message translates to:
  /// **'Get Started (Free)'**
  String get roleContinueFree;

  /// No description provided for @roleContinuePaid.
  ///
  /// In en, this message translates to:
  /// **'Continue to Subscription Plan'**
  String get roleContinuePaid;

  /// No description provided for @sellerDashTitle.
  ///
  /// In en, this message translates to:
  /// **'My Seller Hub'**
  String get sellerDashTitle;

  /// No description provided for @sellerDashHomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Go to Home Feed'**
  String get sellerDashHomeTooltip;

  /// No description provided for @sellerDashSellItem.
  ///
  /// In en, this message translates to:
  /// **'Sell Item'**
  String get sellerDashSellItem;

  /// No description provided for @sellerDashActiveItems.
  ///
  /// In en, this message translates to:
  /// **'Active Items'**
  String get sellerDashActiveItems;

  /// No description provided for @sellerDashTotalEarned.
  ///
  /// In en, this message translates to:
  /// **'Total Earned'**
  String get sellerDashTotalEarned;

  /// No description provided for @sellerDashTotalViews.
  ///
  /// In en, this message translates to:
  /// **'Total Views'**
  String get sellerDashTotalViews;

  /// No description provided for @sellerDashInquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get sellerDashInquiries;

  /// No description provided for @sellerDashActiveTab.
  ///
  /// In en, this message translates to:
  /// **'Active Listings ({count})'**
  String sellerDashActiveTab(Object count);

  /// No description provided for @sellerDashSoldTab.
  ///
  /// In en, this message translates to:
  /// **'Sold ({count})'**
  String sellerDashSoldTab(Object count);

  /// No description provided for @sellerDashAccountName.
  ///
  /// In en, this message translates to:
  /// **'Personal Seller Account'**
  String get sellerDashAccountName;

  /// No description provided for @sellerDashAccountTier.
  ///
  /// In en, this message translates to:
  /// **'Individual Tier • Member since 2026'**
  String get sellerDashAccountTier;

  /// No description provided for @sellerDashIndividualBadge.
  ///
  /// In en, this message translates to:
  /// **'INDIVIDUAL'**
  String get sellerDashIndividualBadge;

  /// No description provided for @sellerDashBusinessBadge.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS'**
  String get sellerDashBusinessBadge;

  /// No description provided for @sellerDashCompanyBadge.
  ///
  /// In en, this message translates to:
  /// **'COMPANY'**
  String get sellerDashCompanyBadge;

  /// No description provided for @sellerDashViewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get sellerDashViewProfile;

  /// No description provided for @homeNearMe.
  ///
  /// In en, this message translates to:
  /// **'Near me'**
  String get homeNearMe;

  /// No description provided for @searchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecent;

  /// No description provided for @searchClearRecents.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClearRecents;

  /// No description provided for @searchEmptyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search for anything on Mambanda Market.'**
  String get searchEmptyPrompt;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String searchNoResults(Object query);

  /// No description provided for @searchNoResultsFiltered.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters.'**
  String get searchNoResultsFiltered;

  /// No description provided for @searchResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String searchResultsCount(num count);

  /// No description provided for @filterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get filterCategory;

  /// No description provided for @filterPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get filterPrice;

  /// No description provided for @filterCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get filterCondition;

  /// No description provided for @filterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get filterSort;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset all'**
  String get filterReset;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get filterApply;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewest;

  /// No description provided for @sortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get sortPriceLow;

  /// No description provided for @sortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get sortPriceHigh;

  /// No description provided for @sortNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest first'**
  String get sortNearest;

  /// No description provided for @priceMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get priceMin;

  /// No description provided for @priceMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get priceMax;

  /// No description provided for @locationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location is off for Mambanda, so we cannot tell you how far away things are.'**
  String get locationDenied;

  /// No description provided for @locationDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked for Mambanda. You can turn it back on in your phone\'s Settings.'**
  String get locationDeniedForever;

  /// No description provided for @locationServicesOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on location on your phone to see what is near you.'**
  String get locationServicesOff;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not work out where you are. Try again in a moment.'**
  String get locationUnavailable;

  /// No description provided for @createUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get createUseMyLocation;

  /// No description provided for @createLocationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Buyers will see roughly how far away this is.'**
  String get createLocationCaptured;

  /// No description provided for @createLocationRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get createLocationRemove;

  /// No description provided for @hubBackfillBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 of your listings does not show buyers how far away it is} other{{count} of your listings do not show buyers how far away they are}}'**
  String hubBackfillBody(num count);

  /// No description provided for @hubBackfillAction.
  ///
  /// In en, this message translates to:
  /// **'Add my location'**
  String get hubBackfillAction;

  /// No description provided for @hubBackfillDismiss.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get hubBackfillDismiss;

  /// No description provided for @hubBackfillConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your location to these listings?'**
  String get hubBackfillConfirmTitle;

  /// No description provided for @hubBackfillConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your approximate position is added to 1 listing.} other{Your approximate position is added to {count} listings.}} Buyers see a distance, never an address, and you can remove it from any listing by editing it.'**
  String hubBackfillConfirmBody(num count);

  /// No description provided for @hubBackfillConfirm.
  ///
  /// In en, this message translates to:
  /// **'Add it'**
  String get hubBackfillConfirm;

  /// No description provided for @hubBackfillDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Added to 1 listing.} other{Added to {count} listings.}}'**
  String hubBackfillDone(num count);

  /// No description provided for @hubBackfillFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update every listing. Try again later.'**
  String get hubBackfillFailed;

  /// No description provided for @sellerDashStatActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get sellerDashStatActive;

  /// No description provided for @sellerDashStatSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get sellerDashStatSold;

  /// No description provided for @sellerDashStatViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get sellerDashStatViews;

  /// No description provided for @sellerDashStatInquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get sellerDashStatInquiries;

  /// No description provided for @sellerDashItemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Listing updated.'**
  String get sellerDashItemUpdated;

  /// No description provided for @sellerDashListingsUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited listings'**
  String get sellerDashListingsUnlimited;

  /// No description provided for @sellerDashListingsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No listings left this month} =1{1 listing left} other{{count} listings left}}'**
  String sellerDashListingsLeft(num count);

  /// No description provided for @sellerDashGoToMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Go to Home Marketplace'**
  String get sellerDashGoToMarketplace;

  /// No description provided for @sellerDashTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get sellerDashTryAgain;

  /// No description provided for @sellerDashNoActiveItems.
  ///
  /// In en, this message translates to:
  /// **'No active items listed yet.'**
  String get sellerDashNoActiveItems;

  /// No description provided for @sellerDashImgsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} imgs'**
  String sellerDashImgsCount(Object count);

  /// No description provided for @sellerDashViewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} views'**
  String sellerDashViewsCount(Object count);

  /// No description provided for @sellerDashChatsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chats'**
  String sellerDashChatsCount(Object count);

  /// No description provided for @sellerDashMarkAsSold.
  ///
  /// In en, this message translates to:
  /// **'Mark as Sold'**
  String get sellerDashMarkAsSold;

  /// No description provided for @sellerDashEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get sellerDashEdit;

  /// No description provided for @sellerDashDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sellerDashDelete;

  /// No description provided for @sellerDashNoSoldItems.
  ///
  /// In en, this message translates to:
  /// **'No sold items yet.'**
  String get sellerDashNoSoldItems;

  /// No description provided for @sellerDashSoldTo.
  ///
  /// In en, this message translates to:
  /// **'Sold to {buyer} on {date}'**
  String sellerDashSoldTo(Object buyer, Object date);

  /// No description provided for @sellerDashDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Listing?'**
  String get sellerDashDeleteTitle;

  /// No description provided for @sellerDashDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String sellerDashDeleteConfirm(Object title);

  /// No description provided for @sellerDashCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sellerDashCancel;

  /// No description provided for @sellerDashListingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted.'**
  String get sellerDashListingDeleted;

  /// No description provided for @sellerDashListedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item listed for sale successfully!'**
  String get sellerDashListedSuccess;

  /// No description provided for @sellerDashMarkedSold.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" marked as sold!'**
  String sellerDashMarkedSold(Object title);

  /// No description provided for @sellerDashSignInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your seller hub.'**
  String get sellerDashSignInPrompt;

  /// No description provided for @sellerDashLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your listings. Check your connection.'**
  String get sellerDashLoadError;

  /// No description provided for @subSelectPlan.
  ///
  /// In en, this message translates to:
  /// **'Select Plan'**
  String get subSelectPlan;

  /// No description provided for @subBusinessStorePlans.
  ///
  /// In en, this message translates to:
  /// **'Business Store Plans'**
  String get subBusinessStorePlans;

  /// No description provided for @subSellerSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Seller Subscriptions'**
  String get subSellerSubscriptions;

  /// No description provided for @subChoosePlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the plan that fits your growth goals.'**
  String get subChoosePlanSubtitle;

  /// No description provided for @subBillingMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subBillingMonthly;

  /// No description provided for @subBillingYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly (Save 20%)'**
  String get subBillingYearly;

  /// No description provided for @subTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get subTermsOfUse;

  /// No description provided for @subPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get subPrivacyPolicy;

  /// No description provided for @subRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get subRestorePurchases;

  /// No description provided for @subSubscribeTo.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to {name}'**
  String subSubscribeTo(Object name);

  /// No description provided for @subPerMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get subPerMonth;

  /// No description provided for @subBilledAnnually.
  ///
  /// In en, this message translates to:
  /// **'Billed annually'**
  String get subBilledAnnually;

  /// No description provided for @subPlanClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get subPlanClassic;

  /// No description provided for @subPlanProBusiness.
  ///
  /// In en, this message translates to:
  /// **'Pro Business'**
  String get subPlanProBusiness;

  /// No description provided for @subPlanVipEnterprise.
  ///
  /// In en, this message translates to:
  /// **'VIP Enterprise'**
  String get subPlanVipEnterprise;

  /// No description provided for @subPlanProSeller.
  ///
  /// In en, this message translates to:
  /// **'Pro Seller'**
  String get subPlanProSeller;

  /// No description provided for @subPlanVipSeller.
  ///
  /// In en, this message translates to:
  /// **'VIP Seller'**
  String get subPlanVipSeller;

  /// No description provided for @subBadgeMostPopular.
  ///
  /// In en, this message translates to:
  /// **'MOST POPULAR'**
  String get subBadgeMostPopular;

  /// No description provided for @subBadgeExclusive.
  ///
  /// In en, this message translates to:
  /// **'EXCLUSIVE'**
  String get subBadgeExclusive;

  /// No description provided for @subBadgeBestValue.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get subBadgeBestValue;

  /// No description provided for @subBadgeTopSeller.
  ///
  /// In en, this message translates to:
  /// **'TOP SELLER'**
  String get subBadgeTopSeller;

  /// No description provided for @subFeatBasicStorefront.
  ///
  /// In en, this message translates to:
  /// **'Basic Storefront Page'**
  String get subFeatBasicStorefront;

  /// No description provided for @subFeatUpTo25Listings.
  ///
  /// In en, this message translates to:
  /// **'Up to 25 Active Listings'**
  String get subFeatUpTo25Listings;

  /// No description provided for @subFeatStandardSearchRanking.
  ///
  /// In en, this message translates to:
  /// **'Standard Search Ranking'**
  String get subFeatStandardSearchRanking;

  /// No description provided for @subFeatBasicCustomerAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Basic Customer Analytics'**
  String get subFeatBasicCustomerAnalytics;

  /// No description provided for @subFeatCustomBrandedStorefront.
  ///
  /// In en, this message translates to:
  /// **'Fully Custom Branded Storefront'**
  String get subFeatCustomBrandedStorefront;

  /// No description provided for @subFeatUnlimitedActiveListings.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Active Listings'**
  String get subFeatUnlimitedActiveListings;

  /// No description provided for @subFeatPrioritySearchRanking.
  ///
  /// In en, this message translates to:
  /// **'Priority Search Ranking'**
  String get subFeatPrioritySearchRanking;

  /// No description provided for @subFeatCustomLogoBanner.
  ///
  /// In en, this message translates to:
  /// **'Custom Logo & Shop Banner'**
  String get subFeatCustomLogoBanner;

  /// No description provided for @subFeatAdvancedSalesAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Advanced Sales Analytics'**
  String get subFeatAdvancedSalesAnalytics;

  /// No description provided for @subFeatAllProFeatures.
  ///
  /// In en, this message translates to:
  /// **'All Pro Features Included'**
  String get subFeatAllProFeatures;

  /// No description provided for @subFeatTopTierHomepage.
  ///
  /// In en, this message translates to:
  /// **'Top Tier Homepage Placement'**
  String get subFeatTopTierHomepage;

  /// No description provided for @subFeatDedicatedAccountManager.
  ///
  /// In en, this message translates to:
  /// **'Dedicated Account Manager'**
  String get subFeatDedicatedAccountManager;

  /// No description provided for @subFeatZeroTransactionFees.
  ///
  /// In en, this message translates to:
  /// **'Zero Marketplace Transaction Fees'**
  String get subFeatZeroTransactionFees;

  /// No description provided for @subFeatVerifiedBusinessBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified Business Badge'**
  String get subFeatVerifiedBusinessBadge;

  /// No description provided for @subFeatPostUpTo5Items.
  ///
  /// In en, this message translates to:
  /// **'Post Up to 5 Items'**
  String get subFeatPostUpTo5Items;

  /// No description provided for @subFeatPersonalSellerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Personal Seller Dashboard'**
  String get subFeatPersonalSellerDashboard;

  /// No description provided for @subFeatStandardSupport.
  ///
  /// In en, this message translates to:
  /// **'Standard Support'**
  String get subFeatStandardSupport;

  /// No description provided for @subFeatUnlimitedItemListings.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Item Listings'**
  String get subFeatUnlimitedItemListings;

  /// No description provided for @subFeatDirectBuyerMessaging.
  ///
  /// In en, this message translates to:
  /// **'Direct Buyer Messaging'**
  String get subFeatDirectBuyerMessaging;

  /// No description provided for @subFeatFeaturedListingBadges.
  ///
  /// In en, this message translates to:
  /// **'Featured Listing Badges'**
  String get subFeatFeaturedListingBadges;

  /// No description provided for @subFeatTopPlacementSearch.
  ///
  /// In en, this message translates to:
  /// **'Top Placement in Search Results'**
  String get subFeatTopPlacementSearch;

  /// No description provided for @subFeatInstantPushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Instant Push Notifications to Buyers'**
  String get subFeatInstantPushNotifications;

  /// No description provided for @subFeat247PrioritySupport.
  ///
  /// In en, this message translates to:
  /// **'24/7 Priority Support'**
  String get subFeat247PrioritySupport;

  /// No description provided for @sellerDashSoldItemFallback.
  ///
  /// In en, this message translates to:
  /// **'Sold item'**
  String get sellerDashSoldItemFallback;

  /// No description provided for @sellerDashBuyerFallback.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get sellerDashBuyerFallback;

  /// No description provided for @sellerDashGeneralCategory.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sellerDashGeneralCategory;

  /// No description provided for @blockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account blocked'**
  String get blockedTitle;

  /// No description provided for @blockedBodyDefault.
  ///
  /// In en, this message translates to:
  /// **'Your account has been blocked and can no longer be used on Mambanda Market.'**
  String get blockedBodyDefault;

  /// No description provided for @suspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account suspended'**
  String get suspendedTitle;

  /// No description provided for @suspendedBodyDefault.
  ///
  /// In en, this message translates to:
  /// **'Your account has been temporarily suspended.'**
  String get suspendedBodyDefault;

  /// No description provided for @suspendedUntil.
  ///
  /// In en, this message translates to:
  /// **'Suspension ends on {date}'**
  String suspendedUntil(Object date);

  /// No description provided for @suspendedIndefinite.
  ///
  /// In en, this message translates to:
  /// **'This suspension has no set end date.'**
  String get suspendedIndefinite;

  /// No description provided for @moderationContactSupport.
  ///
  /// In en, this message translates to:
  /// **'If you believe this is a mistake, please contact support.'**
  String get moderationContactSupport;

  /// No description provided for @moderationCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get moderationCheckAgain;

  /// No description provided for @moderationSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get moderationSignOut;

  /// No description provided for @moderationStillRestricted.
  ///
  /// In en, this message translates to:
  /// **'Your account is still restricted.'**
  String get moderationStillRestricted;

  /// No description provided for @reportListing.
  ///
  /// In en, this message translates to:
  /// **'Report listing'**
  String get reportListing;

  /// No description provided for @reportSeller.
  ///
  /// In en, this message translates to:
  /// **'Report seller'**
  String get reportSeller;

  /// No description provided for @reportReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reportReasonLabel;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or scam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonProhibited.
  ///
  /// In en, this message translates to:
  /// **'Prohibited or illegal item'**
  String get reportReasonProhibited;

  /// No description provided for @reportReasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive or inappropriate'**
  String get reportReasonOffensive;

  /// No description provided for @reportReasonCounterfeit.
  ///
  /// In en, this message translates to:
  /// **'Counterfeit or misleading'**
  String get reportReasonCounterfeit;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportReasonOther;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Add anything that helps us review this.'**
  String get reportDetailsHint;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get reportSubmit;

  /// No description provided for @reportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Thanks — your report has been sent.'**
  String get reportSuccess;

  /// No description provided for @reportError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the report. Please try again.'**
  String get reportError;

  /// No description provided for @reportSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to report.'**
  String get reportSignInRequired;

  /// No description provided for @reportSelectReason.
  ///
  /// In en, this message translates to:
  /// **'Please choose a reason.'**
  String get reportSelectReason;

  /// No description provided for @orderStatusPendingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get orderStatusPendingPayment;

  /// No description provided for @orderStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get orderStatusPaid;

  /// No description provided for @orderStatusFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get orderStatusFulfilled;

  /// No description provided for @orderStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get orderStatusCompleted;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @orderStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get orderStatusRefunded;

  /// No description provided for @payoutStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get payoutStatusPending;

  /// No description provided for @payoutStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get payoutStatusProcessing;

  /// No description provided for @payoutStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get payoutStatusPaid;

  /// No description provided for @payoutStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get payoutStatusFailed;

  /// No description provided for @payoutStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get payoutStatusCancelled;

  /// No description provided for @detailBuyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy now'**
  String get detailBuyNow;

  /// No description provided for @detailVerifiedCompany.
  ///
  /// In en, this message translates to:
  /// **'Verified company'**
  String get detailVerifiedCompany;

  /// No description provided for @detailBuyerProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected purchase — we hold your payment until you confirm delivery.'**
  String get detailBuyerProtected;

  /// No description provided for @checkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutTitle;

  /// No description provided for @checkoutQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get checkoutQuantity;

  /// No description provided for @checkoutEscrowTitle.
  ///
  /// In en, this message translates to:
  /// **'Your money is protected'**
  String get checkoutEscrowTitle;

  /// No description provided for @checkoutEscrowBody.
  ///
  /// In en, this message translates to:
  /// **'We hold your payment safely. The seller is only paid once you confirm you received your order.'**
  String get checkoutEscrowBody;

  /// No description provided for @checkoutDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery details'**
  String get checkoutDeliveryTitle;

  /// No description provided for @checkoutNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get checkoutNameLabel;

  /// No description provided for @checkoutNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the recipient\'s name'**
  String get checkoutNameRequired;

  /// No description provided for @checkoutPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get checkoutPhoneLabel;

  /// No description provided for @checkoutPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get checkoutPhoneRequired;

  /// No description provided for @checkoutAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get checkoutAddressLabel;

  /// No description provided for @checkoutAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a delivery address'**
  String get checkoutAddressRequired;

  /// No description provided for @checkoutCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get checkoutCityLabel;

  /// No description provided for @checkoutCityRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a city'**
  String get checkoutCityRequired;

  /// No description provided for @checkoutNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note for the seller (optional)'**
  String get checkoutNoteLabel;

  /// No description provided for @checkoutNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Landmark, delivery time, size…'**
  String get checkoutNoteHint;

  /// No description provided for @checkoutSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Order summary'**
  String get checkoutSummaryTitle;

  /// No description provided for @checkoutUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} × {count}'**
  String checkoutUnitPrice(Object price, Object count);

  /// No description provided for @checkoutSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get checkoutSubtotal;

  /// No description provided for @checkoutTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get checkoutTotal;

  /// No description provided for @checkoutPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get checkoutPaymentTitle;

  /// No description provided for @checkoutMethodMtn.
  ///
  /// In en, this message translates to:
  /// **'MTN Mobile Money'**
  String get checkoutMethodMtn;

  /// No description provided for @checkoutMethodOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange Money'**
  String get checkoutMethodOrange;

  /// No description provided for @checkoutMomoLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile Money number'**
  String get checkoutMomoLabel;

  /// No description provided for @checkoutMomoHelper.
  ///
  /// In en, this message translates to:
  /// **'You\'ll get a prompt on this number to approve the payment.'**
  String get checkoutMomoHelper;

  /// No description provided for @checkoutMomoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter the number to charge'**
  String get checkoutMomoRequired;

  /// No description provided for @checkoutFixFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete the highlighted fields.'**
  String get checkoutFixFields;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get appearanceSystem;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @checkoutPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} securely'**
  String checkoutPayNow(Object amount);

  /// No description provided for @checkoutSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to buy this item.'**
  String get checkoutSignInRequired;

  /// No description provided for @checkoutOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not place your order. Please try again.'**
  String get checkoutOrderFailed;

  /// No description provided for @checkoutPaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment started. Approve the prompt on your phone to finish.'**
  String get checkoutPaymentPending;

  /// No description provided for @checkoutPaymentOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the payment page. You can pay again from the order.'**
  String get checkoutPaymentOpenFailed;

  /// No description provided for @checkoutPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Order placed, but payment could not start. You can pay from the order.'**
  String get checkoutPaymentFailed;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get myOrders;

  /// No description provided for @myOrdersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track and view your orders'**
  String get myOrdersSubtitle;

  /// No description provided for @inviteFriendsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Earn rewards together'**
  String get inviteFriendsSubtitle;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get ordersTitle;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t bought anything yet.'**
  String get ordersEmpty;

  /// No description provided for @ordersSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your orders.'**
  String get ordersSignInRequired;

  /// No description provided for @ordersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your orders. Check your connection.'**
  String get ordersLoadError;

  /// No description provided for @ordersTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get ordersTryAgain;

  /// No description provided for @ordersLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get ordersLoadMore;

  /// No description provided for @ordersItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String ordersItemCount(int count);

  /// No description provided for @ordersPlacedOn.
  ///
  /// In en, this message translates to:
  /// **'Placed on {date}'**
  String ordersPlacedOn(Object date);

  /// No description provided for @orderDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get orderDetailTitle;

  /// No description provided for @orderDetailLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this order.'**
  String get orderDetailLoadError;

  /// No description provided for @orderDetailItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get orderDetailItems;

  /// No description provided for @orderDetailDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get orderDetailDelivery;

  /// No description provided for @orderDetailNote.
  ///
  /// In en, this message translates to:
  /// **'Your note'**
  String get orderDetailNote;

  /// No description provided for @orderDetailSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get orderDetailSubtotal;

  /// No description provided for @orderDetailTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get orderDetailTotal;

  /// No description provided for @orderDetailQuantity.
  ///
  /// In en, this message translates to:
  /// **'Qty {count}'**
  String orderDetailQuantity(Object count);

  /// No description provided for @orderEscrowPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment not started'**
  String get orderEscrowPendingTitle;

  /// No description provided for @orderEscrowPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been charged yet. Your money is only taken when you pay, and even then we hold it until you confirm delivery.'**
  String get orderEscrowPendingBody;

  /// No description provided for @orderEscrowHeldTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re holding your payment'**
  String get orderEscrowHeldTitle;

  /// No description provided for @orderEscrowHeldBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} is held safely by Mambanda Market. The seller cannot touch it until you confirm you received your order.'**
  String orderEscrowHeldBody(Object amount);

  /// No description provided for @orderEscrowAutoRelease.
  ///
  /// In en, this message translates to:
  /// **'If you don\'t confirm, the payment is released automatically on {date}.'**
  String orderEscrowAutoRelease(Object date);

  /// No description provided for @orderEscrowReleasedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment released'**
  String get orderEscrowReleasedTitle;

  /// No description provided for @orderEscrowReleasedBody.
  ///
  /// In en, this message translates to:
  /// **'You confirmed delivery, so the seller has been paid. Thank you.'**
  String get orderEscrowReleasedBody;

  /// No description provided for @orderPaidDirectTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid to the seller'**
  String get orderPaidDirectTitle;

  /// No description provided for @orderPaidDirectBody.
  ///
  /// In en, this message translates to:
  /// **'This shop is paid as soon as you pay, so there was nothing to hold and nothing for you to confirm.'**
  String get orderPaidDirectBody;

  /// No description provided for @orderEscrowRefundedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment refunded'**
  String get orderEscrowRefundedTitle;

  /// No description provided for @orderEscrowRefundedBody.
  ///
  /// In en, this message translates to:
  /// **'Your payment has been returned to you.'**
  String get orderEscrowRefundedBody;

  /// No description provided for @shipmentCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your delivery code'**
  String get shipmentCodeTitle;

  /// No description provided for @shipmentCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Read this code to the driver when they hand your order over. Don\'t share it before then — it is how we know you actually received your parcel.'**
  String get shipmentCodeBody;

  /// No description provided for @shipmentOnTheRoadTitle.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get shipmentOnTheRoadTitle;

  /// No description provided for @shipmentOnTheRoadBody.
  ///
  /// In en, this message translates to:
  /// **'A driver has your order and is on the way to you.'**
  String get shipmentOnTheRoadBody;

  /// No description provided for @shipmentPreparingTitle.
  ///
  /// In en, this message translates to:
  /// **'Being prepared'**
  String get shipmentPreparingTitle;

  /// No description provided for @shipmentPreparingBody.
  ///
  /// In en, this message translates to:
  /// **'The shop is packing your order for delivery.'**
  String get shipmentPreparingBody;

  /// No description provided for @shipmentDeliveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get shipmentDeliveredTitle;

  /// No description provided for @shipmentDeliveredBody.
  ///
  /// In en, this message translates to:
  /// **'Handed over on {date}.'**
  String shipmentDeliveredBody(Object date);

  /// No description provided for @shipmentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery problem'**
  String get shipmentFailedTitle;

  /// No description provided for @shipmentFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The driver couldn\'t complete this delivery. The shop will be in touch.'**
  String get shipmentFailedBody;

  /// No description provided for @orderConfirmDelivery.
  ///
  /// In en, this message translates to:
  /// **'Confirm delivery'**
  String get orderConfirmDelivery;

  /// No description provided for @orderConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm delivery?'**
  String get orderConfirmTitle;

  /// No description provided for @orderConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This releases {amount} to the seller. Only confirm once you have received your order — this cannot be undone.'**
  String orderConfirmBody(Object amount);

  /// No description provided for @orderConfirmKeep.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get orderConfirmKeep;

  /// No description provided for @orderConfirmRelease.
  ///
  /// In en, this message translates to:
  /// **'Yes, release payment'**
  String get orderConfirmRelease;

  /// No description provided for @orderConfirmedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Delivery confirmed. The seller has been paid.'**
  String get orderConfirmedSuccess;

  /// No description provided for @orderCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get orderCancel;

  /// No description provided for @orderCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get orderCancelTitle;

  /// No description provided for @orderCancelBody.
  ///
  /// In en, this message translates to:
  /// **'The order will be cancelled and nothing will be charged.'**
  String get orderCancelBody;

  /// No description provided for @orderCancelKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep order'**
  String get orderCancelKeep;

  /// No description provided for @orderCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get orderCancelConfirm;

  /// No description provided for @orderCancelledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled.'**
  String get orderCancelledSuccess;

  /// No description provided for @orderPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get orderPayNow;

  /// No description provided for @orderActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get orderActionFailed;

  /// No description provided for @companyDashboard.
  ///
  /// In en, this message translates to:
  /// **'Company dashboard'**
  String get companyDashboard;

  /// No description provided for @companyDashOrdersTab.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get companyDashOrdersTab;

  /// No description provided for @companyDashWalletTab.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get companyDashWalletTab;

  /// No description provided for @companyDashPayoutsTab.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get companyDashPayoutsTab;

  /// No description provided for @companyDashSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to open your company dashboard.'**
  String get companyDashSignInRequired;

  /// No description provided for @companyDashNoOrders.
  ///
  /// In en, this message translates to:
  /// **'No orders yet.'**
  String get companyDashNoOrders;

  /// No description provided for @companyDashOrdersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your orders. Check your connection.'**
  String get companyDashOrdersLoadError;

  /// No description provided for @companyDashDeliverTo.
  ///
  /// In en, this message translates to:
  /// **'Deliver to {name}'**
  String companyDashDeliverTo(Object name);

  /// No description provided for @companyDashMarkFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Mark fulfilled'**
  String get companyDashMarkFulfilled;

  /// No description provided for @companyDashFulfilTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as fulfilled?'**
  String get companyDashFulfilTitle;

  /// No description provided for @companyDashFulfilBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm you have handed over or shipped this order. The buyer is then asked to confirm delivery, which releases your payment.'**
  String get companyDashFulfilBody;

  /// No description provided for @companyDashFulfilCancel.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get companyDashFulfilCancel;

  /// No description provided for @companyDashFulfilConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark fulfilled'**
  String get companyDashFulfilConfirm;

  /// No description provided for @companyDashFulfilledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order marked as fulfilled.'**
  String get companyDashFulfilledSuccess;

  /// No description provided for @walletAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get walletAvailableTitle;

  /// No description provided for @walletAvailableHint.
  ///
  /// In en, this message translates to:
  /// **'Ready to withdraw'**
  String get walletAvailableHint;

  /// No description provided for @walletEscrowTitle.
  ///
  /// In en, this message translates to:
  /// **'Held in escrow'**
  String get walletEscrowTitle;

  /// No description provided for @walletEscrowHint.
  ///
  /// In en, this message translates to:
  /// **'Not yours yet — released when buyers confirm delivery'**
  String get walletEscrowHint;

  /// No description provided for @walletLedgerTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet activity'**
  String get walletLedgerTitle;

  /// No description provided for @walletNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No wallet activity yet.'**
  String get walletNoEntries;

  /// The wallet could not refresh. The balance on screen stays; balances are never shown from the phone's saved copy.
  ///
  /// In en, this message translates to:
  /// **'Could not load your wallet. Check your connection.'**
  String get walletLoadError;

  /// No description provided for @walletKindEscrowHold.
  ///
  /// In en, this message translates to:
  /// **'Held in escrow'**
  String get walletKindEscrowHold;

  /// No description provided for @walletKindEscrowRelease.
  ///
  /// In en, this message translates to:
  /// **'Escrow released'**
  String get walletKindEscrowRelease;

  /// No description provided for @walletKindCommission.
  ///
  /// In en, this message translates to:
  /// **'Platform commission'**
  String get walletKindCommission;

  /// No description provided for @walletKindPayout.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get walletKindPayout;

  /// No description provided for @walletKindRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get walletKindRefund;

  /// No description provided for @walletKindSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get walletKindSale;

  /// No description provided for @walletKindOther.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get walletKindOther;

  /// No description provided for @walletOrderRef.
  ///
  /// In en, this message translates to:
  /// **'Order {reference}'**
  String walletOrderRef(String reference);

  /// No description provided for @payoutRequestCta.
  ///
  /// In en, this message translates to:
  /// **'Request payout'**
  String get payoutRequestCta;

  /// No description provided for @payoutRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Request a payout'**
  String get payoutRequestTitle;

  /// No description provided for @payoutAvailableNote.
  ///
  /// In en, this message translates to:
  /// **'You can withdraw up to {amount}.'**
  String payoutAvailableNote(String amount);

  /// No description provided for @payoutAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (FCFA)'**
  String get payoutAmountLabel;

  /// No description provided for @payoutAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get payoutAmountRequired;

  /// No description provided for @payoutAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get payoutAmountInvalid;

  /// No description provided for @payoutAmountTooHigh.
  ///
  /// In en, this message translates to:
  /// **'That is more than your available balance of {amount}.'**
  String payoutAmountTooHigh(String amount);

  /// No description provided for @payoutMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Payout method'**
  String get payoutMethodLabel;

  /// No description provided for @payoutMethodMtn.
  ///
  /// In en, this message translates to:
  /// **'MTN Mobile Money'**
  String get payoutMethodMtn;

  /// No description provided for @payoutMethodOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange Money'**
  String get payoutMethodOrange;

  /// No description provided for @payoutMethodBank.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get payoutMethodBank;

  /// No description provided for @payoutDestinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Number or account'**
  String get payoutDestinationLabel;

  /// No description provided for @payoutDestinationRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter where to send the money'**
  String get payoutDestinationRequired;

  /// No description provided for @payoutDestinationNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account name (optional)'**
  String get payoutDestinationNameLabel;

  /// No description provided for @payoutSubmit.
  ///
  /// In en, this message translates to:
  /// **'Request payout'**
  String get payoutSubmit;

  /// No description provided for @payoutRequested.
  ///
  /// In en, this message translates to:
  /// **'Payout requested.'**
  String get payoutRequested;

  /// No description provided for @payoutError.
  ///
  /// In en, this message translates to:
  /// **'Could not request the payout. Please try again.'**
  String get payoutError;

  /// No description provided for @payoutsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet.'**
  String get payoutsEmpty;

  /// No description provided for @payoutsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your payouts. Check your connection.'**
  String get payoutsLoadError;

  /// No description provided for @payoutRequestedOn.
  ///
  /// In en, this message translates to:
  /// **'Requested on {date}'**
  String payoutRequestedOn(String date);

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items, brands, categories…'**
  String get homeSearchHint;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find something amazing today'**
  String get homeGreetingSubtitle;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeMoreCategories.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get homeMoreCategories;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Buy, Sell & Connect'**
  String get splashTagline;

  /// No description provided for @upgradeRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade required'**
  String get upgradeRequiredTitle;

  /// No description provided for @upgradeRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Posting new listings requires a premium plan. Would you like to upgrade your subscription now?'**
  String get upgradeRequiredBody;

  /// No description provided for @upgradeCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get upgradeCancel;

  /// No description provided for @upgradeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgradeConfirm;

  /// No description provided for @apiRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed ({code})'**
  String apiRequestFailed(int code);

  /// No description provided for @imagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get imagePlaceholder;

  /// Shown when sign-up is attempted with an address that already has an account.
  ///
  /// In en, this message translates to:
  /// **'That email already has an account. Sign in instead.'**
  String get signUpAlreadyRegistered;

  /// Button taking the user from sign-up to the sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signUpGoToSignIn;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'This version has stopped working'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version of Mambanda Market is required to carry on. Get it to return to your listings and messages.'**
  String get updateRequiredBody;

  /// No description provided for @updateDownload.
  ///
  /// In en, this message translates to:
  /// **'Get the update'**
  String get updateDownload;

  /// Update button for a copy installed from Google Play, which must send the user to the store listing rather than to an APK download.
  ///
  /// In en, this message translates to:
  /// **'Update on Google Play'**
  String get updateOpenStore;

  /// No description provided for @updateRetry.
  ///
  /// In en, this message translates to:
  /// **'I have already updated'**
  String get updateRetry;

  /// No description provided for @updateDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get updateDismiss;

  /// No description provided for @updateNudgeBody.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready. Update to get the latest fixes and features.'**
  String updateNudgeBody(String version);

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateDownloadedTitle.
  ///
  /// In en, this message translates to:
  /// **'Update downloaded'**
  String get updateDownloadedTitle;

  /// No description provided for @updateRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get updateRestart;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// No description provided for @contactSupportSub.
  ///
  /// In en, this message translates to:
  /// **'Questions, problems or feedback'**
  String get contactSupportSub;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get supportTitle;

  /// No description provided for @supportSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get supportSubject;

  /// No description provided for @supportMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get supportMessage;

  /// No description provided for @supportReplyTo.
  ///
  /// In en, this message translates to:
  /// **'We will reply to {email}.'**
  String supportReplyTo(String email);

  /// No description provided for @supportSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSend;

  /// No description provided for @supportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks — your message has been sent.'**
  String get supportSent;

  /// No description provided for @supportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t send your message. Please try again.'**
  String get supportFailed;

  /// No description provided for @supportTooMany.
  ///
  /// In en, this message translates to:
  /// **'You have sent several messages recently. Please try again in an hour.'**
  String get supportTooMany;

  /// No description provided for @supportTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please add a subject and a few more words.'**
  String get supportTooShort;

  /// No description provided for @supportSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to contact support.'**
  String get supportSignInRequired;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get updateAvailableTitle;

  /// No description provided for @updateBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Update now so you do not lose access.'**
  String get updateBannerBody;

  /// No description provided for @updateVerySoon.
  ///
  /// In en, this message translates to:
  /// **'This version stops working in under a minute'**
  String get updateVerySoon;

  /// No description provided for @updateStopsIn.
  ///
  /// In en, this message translates to:
  /// **'This version stops working in {left}'**
  String updateStopsIn(String left);

  /// No description provided for @updateInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String updateInDays(int count);

  /// No description provided for @updateInHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String updateInHours(int count);

  /// No description provided for @updateInMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String updateInMinutes(int count);

  /// No description provided for @trendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trendingTitle;

  /// No description provided for @promoClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get promoClose;

  /// No description provided for @shipFabLabel.
  ///
  /// In en, this message translates to:
  /// **'Ship for me'**
  String get shipFabLabel;

  /// No description provided for @shipTitle.
  ///
  /// In en, this message translates to:
  /// **'Ship something for me'**
  String get shipTitle;

  /// No description provided for @shipIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what you want and where it has to go. We will come back to you with a price in this chat.'**
  String get shipIntro;

  /// No description provided for @shipSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to ask us to ship something.'**
  String get shipSignInRequired;

  /// No description provided for @shipPathQuestion.
  ///
  /// In en, this message translates to:
  /// **'What would you like shipped?'**
  String get shipPathQuestion;

  /// No description provided for @shipPathMarketTitle.
  ///
  /// In en, this message translates to:
  /// **'From Mambanda'**
  String get shipPathMarketTitle;

  /// No description provided for @shipPathMarketBody.
  ///
  /// In en, this message translates to:
  /// **'Pick something already listed here'**
  String get shipPathMarketBody;

  /// No description provided for @shipPathOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get shipPathOtherTitle;

  /// No description provided for @shipPathOtherBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a link or describe it'**
  String get shipPathOtherBody;

  /// No description provided for @shipChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get shipChange;

  /// No description provided for @shipPickProduct.
  ///
  /// In en, this message translates to:
  /// **'Choose a product'**
  String get shipPickProduct;

  /// No description provided for @shipLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Link to the product'**
  String get shipLinkLabel;

  /// No description provided for @shipLinkLabelOptional.
  ///
  /// In en, this message translates to:
  /// **'Link to the product (optional)'**
  String get shipLinkLabelOptional;

  /// No description provided for @shipLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Where you saw it — https://…'**
  String get shipLinkHint;

  /// No description provided for @shipDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get shipDescriptionLabel;

  /// No description provided for @shipDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Make, model, colour, size — whatever helps us find the right one'**
  String get shipDescriptionHint;

  /// No description provided for @shipItemRequired.
  ///
  /// In en, this message translates to:
  /// **'Describe it, or paste a link above'**
  String get shipItemRequired;

  /// No description provided for @shipPhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get shipPhotosLabel;

  /// No description provided for @shipPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. A screenshot counts.'**
  String get shipPhotosHint;

  /// No description provided for @shipPhotoLimit.
  ///
  /// In en, this message translates to:
  /// **'Six photos is the most we need.'**
  String get shipPhotoLimit;

  /// No description provided for @shipCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'What kind of thing is it?'**
  String get shipCategoryLabel;

  /// No description provided for @shipCategoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get shipCategoryRequired;

  /// No description provided for @shipChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get shipChooseCategory;

  /// No description provided for @shipSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'How big is it?'**
  String get shipSizeLabel;

  /// No description provided for @shipSizeRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a size'**
  String get shipSizeRequired;

  /// No description provided for @shipSizeCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe the size'**
  String get shipSizeCustomLabel;

  /// No description provided for @shipSizeCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Roughly how big and how heavy'**
  String get shipSizeCustomHint;

  /// No description provided for @shipSizeCustomRequired.
  ///
  /// In en, this message translates to:
  /// **'Tell us roughly how big it is'**
  String get shipSizeCustomRequired;

  /// No description provided for @shipSizeNoPresets.
  ///
  /// In en, this message translates to:
  /// **'Tell us roughly how big and how heavy it is.'**
  String get shipSizeNoPresets;

  /// No description provided for @shipSizeOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get shipSizeOther;

  /// No description provided for @shipRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'Where it travels'**
  String get shipRouteTitle;

  /// No description provided for @shipFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Coming from'**
  String get shipFromLabel;

  /// No description provided for @shipFromRequired.
  ///
  /// In en, this message translates to:
  /// **'Where is it coming from?'**
  String get shipFromRequired;

  /// No description provided for @shipToLabel.
  ///
  /// In en, this message translates to:
  /// **'Going to'**
  String get shipToLabel;

  /// No description provided for @shipToRequired.
  ///
  /// In en, this message translates to:
  /// **'Where should we deliver it?'**
  String get shipToRequired;

  /// No description provided for @shipOther.
  ///
  /// In en, this message translates to:
  /// **'Somewhere else'**
  String get shipOther;

  /// No description provided for @shipOtherPlace.
  ///
  /// In en, this message translates to:
  /// **'Where?'**
  String get shipOtherPlace;

  /// No description provided for @shipBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Your budget'**
  String get shipBudgetLabel;

  /// No description provided for @shipBudgetHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — it helps us tell you quickly if it is doable'**
  String get shipBudgetHint;

  /// No description provided for @shipContactTitle.
  ///
  /// In en, this message translates to:
  /// **'How we reach you'**
  String get shipContactTitle;

  /// No description provided for @shipNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get shipNameLabel;

  /// No description provided for @shipPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get shipPhoneLabel;

  /// No description provided for @shipPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'We need a number to reach you on'**
  String get shipPhoneRequired;

  /// No description provided for @shipAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get shipAddressLabel;

  /// No description provided for @shipAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — a landmark is fine'**
  String get shipAddressHint;

  /// No description provided for @shipNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Anything else we should know?'**
  String get shipNoteLabel;

  /// No description provided for @shipStepItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get shipStepItem;

  /// No description provided for @shipStepRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get shipStepRoute;

  /// No description provided for @shipStepQuote.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get shipStepQuote;

  /// No description provided for @shipStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get shipStepConfirm;

  /// No description provided for @shipBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get shipBack;

  /// No description provided for @shipContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get shipContinue;

  /// No description provided for @shipConfirmRequest.
  ///
  /// In en, this message translates to:
  /// **'Confirm request'**
  String get shipConfirmRequest;

  /// No description provided for @shipRouteIntro.
  ///
  /// In en, this message translates to:
  /// **'Where do we collect it, and where does it go?'**
  String get shipRouteIntro;

  /// No description provided for @shipQuoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a delivery option'**
  String get shipQuoteTitle;

  /// No description provided for @shipQuoteIntro.
  ///
  /// In en, this message translates to:
  /// **'Prices for {route}. You pay the courier when it arrives.'**
  String shipQuoteIntro(String route);

  /// No description provided for @shipQuoteLoading.
  ///
  /// In en, this message translates to:
  /// **'Working out your price…'**
  String get shipQuoteLoading;

  /// No description provided for @shipQuoteFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not get a price right now.'**
  String get shipQuoteFailed;

  /// No description provided for @shipRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get shipRetry;

  /// No description provided for @shipQuoteManualTitle.
  ///
  /// In en, this message translates to:
  /// **'We’ll quote you in the chat'**
  String get shipQuoteManualTitle;

  /// No description provided for @shipQuoteManualBody.
  ///
  /// In en, this message translates to:
  /// **'This route or size isn’t on our price list yet. Send the request and we’ll come back with a price.'**
  String get shipQuoteManualBody;

  /// No description provided for @shipEtaDays.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} days'**
  String shipEtaDays(int min, int max);

  /// No description provided for @shipEtaDaysOne.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String shipEtaDaysOne(int n);

  /// No description provided for @shipEtaUpTo.
  ///
  /// In en, this message translates to:
  /// **'up to {n} days'**
  String shipEtaUpTo(int n);

  /// No description provided for @shipEtaSameDay.
  ///
  /// In en, this message translates to:
  /// **'Same day'**
  String get shipEtaSameDay;

  /// No description provided for @shipPayOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Pay on delivery'**
  String get shipPayOnDelivery;

  /// No description provided for @shipPayOnDeliveryAmount.
  ///
  /// In en, this message translates to:
  /// **'{price} · pay on delivery'**
  String shipPayOnDeliveryAmount(String price);

  /// No description provided for @shipCollected.
  ///
  /// In en, this message translates to:
  /// **'Paid {price} on delivery'**
  String shipCollected(String price);

  /// No description provided for @shipCodBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay {price} to the courier'**
  String shipCodBannerTitle(String price);

  /// No description provided for @shipCodBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery. Nothing to pay before it arrives.'**
  String get shipCodBannerBody;

  /// No description provided for @shipSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your request'**
  String get shipSummaryTitle;

  /// No description provided for @shipSummaryItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get shipSummaryItem;

  /// No description provided for @shipSummaryRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get shipSummaryRoute;

  /// No description provided for @shipSummarySize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get shipSummarySize;

  /// No description provided for @shipSummaryTier.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get shipSummaryTier;

  /// No description provided for @shipSummaryPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get shipSummaryPrice;

  /// No description provided for @shipSummaryPriceManual.
  ///
  /// In en, this message translates to:
  /// **'Quoted in the chat'**
  String get shipSummaryPriceManual;

  /// No description provided for @shipConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Shipment confirmed!'**
  String get shipConfirmedTitle;

  /// No description provided for @shipConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'We’ve booked it. Pay {price} to the courier when it arrives.'**
  String shipConfirmedBody(String price);

  /// No description provided for @shipRequestSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get shipRequestSentTitle;

  /// No description provided for @shipRequestSentBody.
  ///
  /// In en, this message translates to:
  /// **'We’ll come back with a price in the chat.'**
  String get shipRequestSentBody;

  /// No description provided for @shipReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get shipReferenceLabel;

  /// No description provided for @shipViewTracking.
  ///
  /// In en, this message translates to:
  /// **'View tracking'**
  String get shipViewTracking;

  /// No description provided for @shipDownloadConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Download confirmation'**
  String get shipDownloadConfirmation;

  /// No description provided for @shipBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get shipBackToHome;

  /// No description provided for @shipOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open the chat'**
  String get shipOpenChat;

  /// No description provided for @shipTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get shipTabActive;

  /// No description provided for @shipTabPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get shipTabPast;

  /// No description provided for @shipNoneActive.
  ///
  /// In en, this message translates to:
  /// **'Nothing on the way'**
  String get shipNoneActive;

  /// No description provided for @shipNonePast.
  ///
  /// In en, this message translates to:
  /// **'No past shipments'**
  String get shipNonePast;

  /// No description provided for @shipArrivingToday.
  ///
  /// In en, this message translates to:
  /// **'Arriving today'**
  String get shipArrivingToday;

  /// No description provided for @shipArrivingIn.
  ///
  /// In en, this message translates to:
  /// **'Arriving in {days}'**
  String shipArrivingIn(String days);

  /// No description provided for @shipArrivingLate.
  ///
  /// In en, this message translates to:
  /// **'Running late — check the chat'**
  String get shipArrivingLate;

  /// No description provided for @shipCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get shipCurrentLocation;

  /// No description provided for @shipOpenInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in maps'**
  String get shipOpenInMaps;

  /// No description provided for @shipNewPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'New price: {price}'**
  String shipNewPriceTitle(String price);

  /// No description provided for @shipNewPriceBody.
  ///
  /// In en, this message translates to:
  /// **'We adjusted the price for this request. Accept it to go ahead.'**
  String get shipNewPriceBody;

  /// No description provided for @shipNewPriceUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String shipNewPriceUntil(String date);

  /// No description provided for @shipAcceptPrice.
  ///
  /// In en, this message translates to:
  /// **'Accept price'**
  String get shipAcceptPrice;

  /// No description provided for @shipAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted. We’re on it.'**
  String get shipAccepted;

  /// No description provided for @shipAcceptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not accept the price. Try again.'**
  String get shipAcceptFailed;

  /// No description provided for @shipDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get shipDocumentsTitle;

  /// No description provided for @shipDocConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Booking confirmation'**
  String get shipDocConfirmation;

  /// No description provided for @shipDocReceipt.
  ///
  /// In en, this message translates to:
  /// **'Delivery receipt'**
  String get shipDocReceipt;

  /// No description provided for @shipDocOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get shipDocOpen;

  /// No description provided for @shipDocShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shipDocShare;

  /// No description provided for @shipDocNone.
  ///
  /// In en, this message translates to:
  /// **'Your confirmation will appear here shortly.'**
  String get shipDocNone;

  /// No description provided for @shipDocNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready yet — try again in a moment.'**
  String get shipDocNotReady;

  /// No description provided for @shipDocOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the document.'**
  String get shipDocOpenFailed;

  /// No description provided for @shipDocEmailed.
  ///
  /// In en, this message translates to:
  /// **'Also sent to {email}'**
  String shipDocEmailed(String email);

  /// No description provided for @locOpenInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get locOpenInMaps;

  /// No description provided for @locStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get locStop;

  /// No description provided for @locPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locPinTitle;

  /// No description provided for @locLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Live location'**
  String get locLiveTitle;

  /// No description provided for @locLiveEnded.
  ///
  /// In en, this message translates to:
  /// **'Live location ended'**
  String get locLiveEnded;

  /// No description provided for @locLiveStopped.
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped'**
  String get locLiveStopped;

  /// No description provided for @locUntil.
  ///
  /// In en, this message translates to:
  /// **'until {time}'**
  String locUntil(String time);

  /// No description provided for @locUpdated.
  ///
  /// In en, this message translates to:
  /// **'updated {time}'**
  String locUpdated(String time);

  /// No description provided for @locShareOnce.
  ///
  /// In en, this message translates to:
  /// **'Send my location'**
  String get locShareOnce;

  /// No description provided for @locShareLive.
  ///
  /// In en, this message translates to:
  /// **'Share live location'**
  String get locShareLive;

  /// No description provided for @locChooseDuration.
  ///
  /// In en, this message translates to:
  /// **'How long should we share it?'**
  String get locChooseDuration;

  /// No description provided for @locFor15.
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get locFor15;

  /// No description provided for @locFor1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get locFor1h;

  /// No description provided for @locFor8h.
  ///
  /// In en, this message translates to:
  /// **'8 hours'**
  String get locFor8h;

  /// No description provided for @locSharingBanner.
  ///
  /// In en, this message translates to:
  /// **'Sharing your live location'**
  String get locSharingBanner;

  /// No description provided for @locServicesOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on location to share where you are.'**
  String get locServicesOff;

  /// No description provided for @locDenied.
  ///
  /// In en, this message translates to:
  /// **'Mambanda needs location permission to share where you are.'**
  String get locDenied;

  /// No description provided for @locDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked for Mambanda. Turn it on in Settings.'**
  String get locDeniedForever;

  /// No description provided for @locFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not read your location just now.'**
  String get locFailed;

  /// No description provided for @shipPickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get shipPickupTitle;

  /// No description provided for @shipDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get shipDeliveryTitle;

  /// No description provided for @shipDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get shipDetailsTitle;

  /// No description provided for @shipPickupAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup address'**
  String get shipPickupAddressLabel;

  /// No description provided for @shipPickupAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Shop, street or landmark — whatever we should look for'**
  String get shipPickupAddressHint;

  /// No description provided for @shipPickupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Who we collect from'**
  String get shipPickupNameLabel;

  /// No description provided for @shipPickupNameHint.
  ///
  /// In en, this message translates to:
  /// **'The seller, the shop, a friend'**
  String get shipPickupNameHint;

  /// No description provided for @shipPickupPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Their phone'**
  String get shipPickupPhoneLabel;

  /// No description provided for @shipDeliveryNameHint.
  ///
  /// In en, this message translates to:
  /// **'Leave yours, or whoever receives it'**
  String get shipDeliveryNameHint;

  /// No description provided for @shipSizeChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a size'**
  String get shipSizeChoose;

  /// No description provided for @shipSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send the request'**
  String get shipSubmit;

  /// No description provided for @shipFixFields.
  ///
  /// In en, this message translates to:
  /// **'A few things still need filling in.'**
  String get shipFixFields;

  /// No description provided for @shipUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Your photos would not upload. Try again.'**
  String get shipUploadFailed;

  /// No description provided for @shipFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send your request. Try again.'**
  String get shipFailed;

  /// No description provided for @shipCreated.
  ///
  /// In en, this message translates to:
  /// **'Sent. We will reply here.'**
  String get shipCreated;

  /// No description provided for @shipUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Shipping requests are not open yet.'**
  String get shipUnavailable;

  /// No description provided for @shipTooMany.
  ///
  /// In en, this message translates to:
  /// **'You already have requests waiting for a reply.'**
  String get shipTooMany;

  /// No description provided for @shipListingGone.
  ///
  /// In en, this message translates to:
  /// **'That product is no longer available.'**
  String get shipListingGone;

  /// No description provided for @shipPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a product'**
  String get shipPickerTitle;

  /// No description provided for @shipPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name…'**
  String get shipPickerSearchHint;

  /// No description provided for @shipPickerFavorites.
  ///
  /// In en, this message translates to:
  /// **'Your saved items'**
  String get shipPickerFavorites;

  /// No description provided for @shipPickerSuggested.
  ///
  /// In en, this message translates to:
  /// **'On the marketplace'**
  String get shipPickerSuggested;

  /// No description provided for @shipPickerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches that.'**
  String get shipPickerNoMatch;

  /// No description provided for @shipThreadTitle.
  ///
  /// In en, this message translates to:
  /// **'Shipping request'**
  String get shipThreadTitle;

  /// No description provided for @shipStatusNew.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a reply'**
  String get shipStatusNew;

  /// No description provided for @shipStatusReviewing.
  ///
  /// In en, this message translates to:
  /// **'We are looking at it'**
  String get shipStatusReviewing;

  /// No description provided for @shipStatusQuoted.
  ///
  /// In en, this message translates to:
  /// **'You have a price'**
  String get shipStatusQuoted;

  /// No description provided for @shipStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get shipStatusAccepted;

  /// No description provided for @shipStatusSourcing.
  ///
  /// In en, this message translates to:
  /// **'We are getting it'**
  String get shipStatusSourcing;

  /// No description provided for @shipStatusInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get shipStatusInTransit;

  /// No description provided for @shipStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get shipStatusDelivered;

  /// No description provided for @shipStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get shipStatusCancelled;

  /// No description provided for @shipStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'We could not take this on'**
  String get shipStatusDeclined;

  /// No description provided for @shipStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'The price has expired'**
  String get shipStatusExpired;

  /// No description provided for @supportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Support chat is not open yet.'**
  String get supportUnavailable;

  /// No description provided for @supportThreadTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportThreadTitle;

  /// No description provided for @shipMyShipments.
  ///
  /// In en, this message translates to:
  /// **'My shipments'**
  String get shipMyShipments;

  /// No description provided for @shipNewRequest.
  ///
  /// In en, this message translates to:
  /// **'Ask us to ship something'**
  String get shipNewRequest;

  /// No description provided for @shipNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No shipments yet'**
  String get shipNoneYet;

  /// No description provided for @shipNoneYetBody.
  ///
  /// In en, this message translates to:
  /// **'Ask us to ship a product and you will be able to follow it from here.'**
  String get shipNoneYetBody;

  /// No description provided for @shipTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Where it is'**
  String get shipTrackingTitle;

  /// No description provided for @shipNoTrackingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing to follow yet. We will update this as it moves.'**
  String get shipNoTrackingYet;

  /// No description provided for @shipLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get shipLastSeen;

  /// No description provided for @shipChatAbout.
  ///
  /// In en, this message translates to:
  /// **'Chat about this'**
  String get shipChatAbout;

  /// No description provided for @shipQuotedAt.
  ///
  /// In en, this message translates to:
  /// **'Quoted at {price}'**
  String shipQuotedAt(Object price);

  /// No description provided for @shipRoute.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to}'**
  String shipRoute(Object from, Object to);

  /// No description provided for @trackReceived.
  ///
  /// In en, this message translates to:
  /// **'We have your request'**
  String get trackReceived;

  /// No description provided for @trackSourcing.
  ///
  /// In en, this message translates to:
  /// **'Getting the item'**
  String get trackSourcing;

  /// No description provided for @trackPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get trackPickedUp;

  /// No description provided for @trackInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get trackInTransit;

  /// No description provided for @trackCustoms.
  ///
  /// In en, this message translates to:
  /// **'At customs'**
  String get trackCustoms;

  /// No description provided for @trackArrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived in the country'**
  String get trackArrived;

  /// No description provided for @trackOutForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for delivery'**
  String get trackOutForDelivery;

  /// No description provided for @trackDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get trackDelivered;

  /// No description provided for @trackDelayed.
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get trackDelayed;

  /// No description provided for @trendTabNow.
  ///
  /// In en, this message translates to:
  /// **'Trending now'**
  String get trendTabNow;

  /// No description provided for @trendTabNear.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get trendTabNear;

  /// No description provided for @trendTabForYou.
  ///
  /// In en, this message translates to:
  /// **'Because you like'**
  String get trendTabForYou;

  /// No description provided for @trendSaves.
  ///
  /// In en, this message translates to:
  /// **'saves'**
  String get trendSaves;

  /// No description provided for @trendViews.
  ///
  /// In en, this message translates to:
  /// **'views'**
  String get trendViews;

  /// No description provided for @trendMakeOffer.
  ///
  /// In en, this message translates to:
  /// **'Make an offer'**
  String get trendMakeOffer;

  /// No description provided for @trendBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get trendBuy;

  /// No description provided for @trendJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get trendJustNow;

  /// No description provided for @trendHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String trendHoursAgo(int hours);

  /// No description provided for @trendDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String trendDaysAgo(int days);

  /// No description provided for @deliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Mambanda Delivery'**
  String get deliveryTitle;

  /// No description provided for @deliveryHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Need something moved?'**
  String get deliveryHeroTitle;

  /// No description provided for @deliveryHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Pickup and delivery across Douala. Tracked live, and you pay the courier when it arrives.'**
  String get deliveryHeroBody;

  /// No description provided for @deliveryShipCta.
  ///
  /// In en, this message translates to:
  /// **'Ship something'**
  String get deliveryShipCta;

  /// No description provided for @deliveryCounts.
  ///
  /// In en, this message translates to:
  /// **'{active} active · {past} delivered'**
  String deliveryCounts(int active, int past);

  /// No description provided for @deliveryNoShipmentsYet.
  ///
  /// In en, this message translates to:
  /// **'No shipments yet'**
  String get deliveryNoShipmentsYet;

  /// No description provided for @deliveryTagline.
  ///
  /// In en, this message translates to:
  /// **'Tracked · Pay on delivery'**
  String get deliveryTagline;

  /// No description provided for @deliveryOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to do?'**
  String get deliveryOptionsTitle;

  /// No description provided for @deliveryOptionsBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to use our delivery service.'**
  String get deliveryOptionsBody;

  /// No description provided for @deliveryOptPurchaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Deliver my purchase'**
  String get deliveryOptPurchaseTitle;

  /// No description provided for @deliveryOptPurchaseBody.
  ///
  /// In en, this message translates to:
  /// **'Bought something on Mambanda? We\'ll bring it to you.'**
  String get deliveryOptPurchaseBody;

  /// No description provided for @deliveryOptPurchaseCta.
  ///
  /// In en, this message translates to:
  /// **'Arrange delivery'**
  String get deliveryOptPurchaseCta;

  /// No description provided for @deliveryOptShipTitle.
  ///
  /// In en, this message translates to:
  /// **'Ship something'**
  String get deliveryOptShipTitle;

  /// No description provided for @deliveryOptShipBody.
  ///
  /// In en, this message translates to:
  /// **'Need to send an item to someone? Get a price now.'**
  String get deliveryOptShipBody;

  /// No description provided for @deliveryOptShipCta.
  ///
  /// In en, this message translates to:
  /// **'Get a price'**
  String get deliveryOptShipCta;

  /// No description provided for @deliveryOptBuyTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy & deliver'**
  String get deliveryOptBuyTitle;

  /// No description provided for @deliveryOptBuyBody.
  ///
  /// In en, this message translates to:
  /// **'Found something outside Mambanda? Paste the link and we\'ll fetch it.'**
  String get deliveryOptBuyBody;

  /// No description provided for @deliveryOptBuyCta.
  ///
  /// In en, this message translates to:
  /// **'Send the link'**
  String get deliveryOptBuyCta;

  /// No description provided for @deliveryStatOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Nothing on the way} =1{1 package on the way} other{{n} packages on the way}}'**
  String deliveryStatOnTheWay(int n);

  /// No description provided for @deliveryStatDelivered.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No deliveries yet} =1{1 delivered} other{{n} delivered}}'**
  String deliveryStatDelivered(int n);

  /// No description provided for @deliveryStatTagline.
  ///
  /// In en, this message translates to:
  /// **'Tracked · Pay on delivery'**
  String get deliveryStatTagline;

  /// No description provided for @shipBannerOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'Your package is on the way!'**
  String get shipBannerOnTheWay;

  /// No description provided for @shipBannerBooked.
  ///
  /// In en, this message translates to:
  /// **'We\'ve got your request'**
  String get shipBannerBooked;

  /// No description provided for @shipBannerQuoted.
  ///
  /// In en, this message translates to:
  /// **'Your price is ready'**
  String get shipBannerQuoted;

  /// No description provided for @shipBannerDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered!'**
  String get shipBannerDelivered;

  /// No description provided for @shipBannerClosed.
  ///
  /// In en, this message translates to:
  /// **'This request is closed'**
  String get shipBannerClosed;

  /// No description provided for @shipPackageIn.
  ///
  /// In en, this message translates to:
  /// **'Your package is in {place}'**
  String shipPackageIn(String place);

  /// No description provided for @shipUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {when}'**
  String shipUpdatedAgo(String when);

  /// No description provided for @shipJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get shipJustNow;

  /// No description provided for @shipMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String shipMinutesAgo(int n);

  /// No description provided for @shipHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour ago} other{{n} hours ago}}'**
  String shipHoursAgo(int n);

  /// No description provided for @shipDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{yesterday} other{{n} days ago}}'**
  String shipDaysAgo(int n);

  /// No description provided for @shipTrackPackage.
  ///
  /// In en, this message translates to:
  /// **'Track package'**
  String get shipTrackPackage;

  /// No description provided for @shipViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get shipViewDetails;

  /// No description provided for @shipDocumentsAndReceipt.
  ///
  /// In en, this message translates to:
  /// **'Documents & receipt'**
  String get shipDocumentsAndReceipt;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Updates on your deliveries, orders and offers will show up here.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your notifications.'**
  String get notificationsOpenError;

  /// No description provided for @notificationsPrefTitle.
  ///
  /// In en, this message translates to:
  /// **'Offers & news'**
  String get notificationsPrefTitle;

  /// No description provided for @notificationsPrefSub.
  ///
  /// In en, this message translates to:
  /// **'Deals, tips and what\'s new. Delivery and order updates always arrive.'**
  String get notificationsPrefSub;

  /// No description provided for @notificationChannelMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notificationChannelMessages;

  /// No description provided for @notificationChannelMessagesDesc.
  ///
  /// In en, this message translates to:
  /// **'New messages from buyers and sellers.'**
  String get notificationChannelMessagesDesc;

  /// No description provided for @notificationChannelShipping.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get notificationChannelShipping;

  /// No description provided for @notificationChannelShippingDesc.
  ///
  /// In en, this message translates to:
  /// **'Your parcel\'s status, price and checkpoints.'**
  String get notificationChannelShippingDesc;

  /// No description provided for @notificationChannelOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get notificationChannelOrders;

  /// No description provided for @notificationChannelOrdersDesc.
  ///
  /// In en, this message translates to:
  /// **'Payments, shipping and delivery of your orders.'**
  String get notificationChannelOrdersDesc;

  /// No description provided for @notificationChannelAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'News & offers'**
  String get notificationChannelAnnouncements;

  /// No description provided for @notificationChannelAnnouncementsDesc.
  ///
  /// In en, this message translates to:
  /// **'Announcements, deals and messages from Mambanda.'**
  String get notificationChannelAnnouncementsDesc;

  /// No description provided for @notifKindListing.
  ///
  /// In en, this message translates to:
  /// **'Your listing'**
  String get notifKindListing;

  /// No description provided for @notifKindFromMambanda.
  ///
  /// In en, this message translates to:
  /// **'From Mambanda'**
  String get notifKindFromMambanda;

  /// No description provided for @notifKindUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get notifKindUpdate;

  /// No description provided for @notifActionChat.
  ///
  /// In en, this message translates to:
  /// **'Open the chat'**
  String get notifActionChat;

  /// No description provided for @notifActionTrack.
  ///
  /// In en, this message translates to:
  /// **'Track package'**
  String get notifActionTrack;

  /// No description provided for @notifActionOrder.
  ///
  /// In en, this message translates to:
  /// **'View order'**
  String get notifActionOrder;

  /// No description provided for @notifActionListing.
  ///
  /// In en, this message translates to:
  /// **'View listing'**
  String get notifActionListing;

  /// No description provided for @notifActionLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get notifActionLink;

  /// No description provided for @notifActionOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get notifActionOpen;

  /// No description provided for @backAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get backAgainToExit;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Your profile, settings, saved items and listings are deleted. Your shipment history and conversations are kept for security and auditing.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountSendsTo.
  ///
  /// In en, this message translates to:
  /// **'We will email a confirmation link to {email}. The deletion only happens once you open it.'**
  String deleteAccountSendsTo(String email);

  /// No description provided for @deleteAccountReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for leaving (optional)'**
  String get deleteAccountReason;

  /// No description provided for @deleteAccountContinue.
  ///
  /// In en, this message translates to:
  /// **'Send confirmation'**
  String get deleteAccountContinue;

  /// No description provided for @deleteAccountSent.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm the deletion.'**
  String get deleteAccountSent;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the deletion. Please try again.'**
  String get deleteAccountFailed;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteAccountIrreversible.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteAccountIrreversible;

  /// Shown when the auth server accepted the request but could not hand the email to the mail provider.
  ///
  /// In en, this message translates to:
  /// **'We could not send the confirmation email just now. This is on our side — you can continue with Google, or try again in a few minutes.'**
  String get authEmailUndeliverable;

  /// Sign-in failed because the pair did not match.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authInvalidCredentials;

  /// Password rejected by the server's strength rule.
  ///
  /// In en, this message translates to:
  /// **'That password is too weak. Use at least 8 characters.'**
  String get authWeakPassword;

  /// Server rejected the address as malformed.
  ///
  /// In en, this message translates to:
  /// **'That email address does not look valid.'**
  String get authEmailInvalid;

  /// A recovery or confirmation link is single-use and short-lived.
  ///
  /// In en, this message translates to:
  /// **'That link has expired or has already been used. Please request a new one.'**
  String get authLinkExpired;

  /// Last-resort message so raw server text is never shown to a user.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authGenericFailure;

  /// Opens the sheet with views, inquiries and listing counts.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get sellerDashAnalytics;

  /// Pricing mode: seller will discuss the price in chat.
  ///
  /// In en, this message translates to:
  /// **'Negotiable'**
  String get priceNegotiable;

  /// A negotiable listing that still states a price: the price, open to offers.
  ///
  /// In en, this message translates to:
  /// **'{price} · Negotiable'**
  String priceNegotiableAmount(String price);

  /// Price field label when the pricing is Negotiable, where a price is optional.
  ///
  /// In en, this message translates to:
  /// **'Price (FCFA) — optional'**
  String get createPriceOptionalLabel;

  /// Helper under the price field when pricing is Negotiable.
  ///
  /// In en, this message translates to:
  /// **'Buyers see it as your asking price, open to offers. Leave it empty to show just “Negotiable”.'**
  String get createPriceNegotiableHelper;

  /// Pricing mode: price quoted per job after contact.
  ///
  /// In en, this message translates to:
  /// **'On request'**
  String get priceOnRequest;

  /// Pricing mode: given away at no cost.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get priceFree;

  /// Pricing mode: a starting price.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String priceFrom(String price);

  /// Pricing mode: hourly rate.
  ///
  /// In en, this message translates to:
  /// **'{price}/hr'**
  String pricePerHour(String price);

  /// Pricing mode: daily rate.
  ///
  /// In en, this message translates to:
  /// **'{price}/day'**
  String pricePerDay(String price);

  /// Listing kind: a physical item that can be bought and delivered.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get listingKindProduct;

  /// Listing kind: work offered — repairs, tutoring, catering.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get listingKindService;

  /// Listing kind: a vacancy being advertised.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get listingKindJob;

  /// Heading for the kind selector at the top of the create form.
  ///
  /// In en, this message translates to:
  /// **'What are you listing?'**
  String get createKindLabel;

  /// Helper under Product.
  ///
  /// In en, this message translates to:
  /// **'Something physical you will hand over or deliver.'**
  String get createKindProductHint;

  /// Helper under Service.
  ///
  /// In en, this message translates to:
  /// **'Work you do — repairs, beauty, tutoring, transport.'**
  String get createKindServiceHint;

  /// Helper under Job.
  ///
  /// In en, this message translates to:
  /// **'A position you are hiring for.'**
  String get createKindJobHint;

  /// Helper under the category field after choosing Service or Job selected its group automatically.
  ///
  /// In en, this message translates to:
  /// **'Filled in from the type above. Tap to choose a more specific one.'**
  String get createCategoryAutoPicked;

  /// Label for the pricing-mode dropdown.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get createPriceModeLabel;

  /// Pricing mode option: one set amount.
  ///
  /// In en, this message translates to:
  /// **'Fixed price'**
  String get priceModeFixed;

  /// Pricing mode option: a floor price.
  ///
  /// In en, this message translates to:
  /// **'Starting at'**
  String get priceModeFromLabel;

  /// Pricing mode option.
  ///
  /// In en, this message translates to:
  /// **'Per hour'**
  String get priceModeHourly;

  /// Pricing mode option.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get priceModeDaily;

  /// Heading above the image picker. Kind-neutral: the same form publishes products, services and jobs.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get createPhotos;

  /// Shown under the image picker when the listing is not a product.
  ///
  /// In en, this message translates to:
  /// **'Optional for services and jobs.'**
  String get createPhotosOptional;

  /// Location helper for services and jobs; the product one talks about collecting an item.
  ///
  /// In en, this message translates to:
  /// **'Where you work, so buyers nearby can find you.'**
  String get createLocationHelperService;

  /// No description provided for @chatReportMessage.
  ///
  /// In en, this message translates to:
  /// **'Report message'**
  String get chatReportMessage;

  /// No description provided for @chatHeldLabel.
  ///
  /// In en, this message translates to:
  /// **'Being reviewed — not delivered yet'**
  String get chatHeldLabel;

  /// No description provided for @chatRejectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Not delivered'**
  String get chatRejectedLabel;

  /// No description provided for @chatAskReview.
  ///
  /// In en, this message translates to:
  /// **'Ask for a review'**
  String get chatAskReview;

  /// No description provided for @chatReviewRequested.
  ///
  /// In en, this message translates to:
  /// **'Review requested'**
  String get chatReviewRequested;

  /// No description provided for @chatAppealTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for a review'**
  String get chatAppealTitle;

  /// No description provided for @chatAppealBody.
  ///
  /// In en, this message translates to:
  /// **'Someone from our team will look at this message again. Add anything that explains it (optional).'**
  String get chatAppealBody;

  /// No description provided for @chatAppealHint.
  ///
  /// In en, this message translates to:
  /// **'Explain the context (optional)'**
  String get chatAppealHint;

  /// No description provided for @chatAppealSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get chatAppealSend;

  /// No description provided for @chatAppealSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks — we\'ll take another look.'**
  String get chatAppealSent;

  /// No description provided for @chatAppealError.
  ///
  /// In en, this message translates to:
  /// **'Could not send the request. Try again.'**
  String get chatAppealError;

  /// No description provided for @chatScreeningNotice.
  ///
  /// In en, this message translates to:
  /// **'Messages are checked automatically to protect you from scams.'**
  String get chatScreeningNotice;

  /// No description provided for @chatScreeningLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get chatScreeningLearnMore;

  /// No description provided for @hubNeedsChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Needs changes'**
  String get hubNeedsChangesTitle;

  /// No description provided for @hubNeedsChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Hidden until you update it:'**
  String get hubNeedsChangesBody;

  /// No description provided for @hubFixNow.
  ///
  /// In en, this message translates to:
  /// **'Fix now'**
  String get hubFixNow;

  /// No description provided for @hubHiddenByTeam.
  ///
  /// In en, this message translates to:
  /// **'Hidden by Mambanda. Contact support to ask why.'**
  String get hubHiddenByTeam;

  /// No description provided for @listingReviewLive.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your listing is live again.'**
  String get listingReviewLive;

  /// No description provided for @listingReviewStill.
  ///
  /// In en, this message translates to:
  /// **'Saved, but still to fix:'**
  String get listingReviewStill;

  /// No description provided for @createDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get createDetailsTitle;

  /// No description provided for @createDetailsHelp.
  ///
  /// In en, this message translates to:
  /// **'Buyers filter on these — the more you fill in, the easier you are to find.'**
  String get createDetailsHelp;

  /// No description provided for @createDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Please fill in: {fields}'**
  String createDetailsMissing(String fields);

  /// No description provided for @createDetailsRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get createDetailsRequired;

  /// No description provided for @createDetailsNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number in range'**
  String get createDetailsNumber;

  /// No description provided for @detailsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get detailsYes;

  /// No description provided for @homeAnnouncementClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get homeAnnouncementClose;

  /// No description provided for @walletTitle.
  ///
  /// In en, this message translates to:
  /// **'My wallet'**
  String get walletTitle;

  /// No description provided for @walletMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Referral earnings and withdrawals'**
  String get walletMenuSubtitle;

  /// No description provided for @walletOpen.
  ///
  /// In en, this message translates to:
  /// **'Open my wallet'**
  String get walletOpen;

  /// No description provided for @walletBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get walletBalance;

  /// No description provided for @walletWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get walletWithdraw;

  /// No description provided for @walletMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum withdrawal: {amount}'**
  String walletMinimum(String amount);

  /// No description provided for @walletRewardExplainer.
  ///
  /// In en, this message translates to:
  /// **'You earn {amount} each time a friend you invited completes their first purchase.'**
  String walletRewardExplainer(String amount);

  /// No description provided for @walletRewardOff.
  ///
  /// In en, this message translates to:
  /// **'Referral rewards will show here when they are switched on.'**
  String get walletRewardOff;

  /// No description provided for @walletWithdrawals.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals'**
  String get walletWithdrawals;

  /// No description provided for @walletStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get walletStatusPaid;

  /// No description provided for @walletStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not sent — back in your balance'**
  String get walletStatusRejected;

  /// No description provided for @walletStatusRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested — we’ll send it soon'**
  String get walletStatusRequested;

  /// No description provided for @walletHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get walletHistory;

  /// No description provided for @walletEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Invite friends to start earning.'**
  String get walletEmpty;

  /// No description provided for @walletEntryReward.
  ///
  /// In en, this message translates to:
  /// **'Referral reward'**
  String get walletEntryReward;

  /// No description provided for @walletEntryMilestone.
  ///
  /// In en, this message translates to:
  /// **'Referral milestone bonus'**
  String get walletEntryMilestone;

  /// No description provided for @walletEntryCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission on a friend\'s subscription'**
  String get walletEntryCommission;

  /// No description provided for @walletEntryWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get walletEntryWithdrawal;

  /// No description provided for @walletEntryReversal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal returned'**
  String get walletEntryReversal;

  /// No description provided for @walletEntryAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get walletEntryAdjustment;

  /// No description provided for @walletWithdrawDone.
  ///
  /// In en, this message translates to:
  /// **'Request sent — you’ll get a notification when the money is on its way.'**
  String get walletWithdrawDone;

  /// No description provided for @walletWithdrawHelp.
  ///
  /// In en, this message translates to:
  /// **'We send it to your mobile money number, usually within a day.'**
  String get walletWithdrawHelp;

  /// No description provided for @walletNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile money number'**
  String get walletNumber;

  /// No description provided for @walletAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get walletAmount;

  /// No description provided for @walletWithdrawSubmit.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawal'**
  String get walletWithdrawSubmit;

  /// No description provided for @walletErrorMinimum.
  ///
  /// In en, this message translates to:
  /// **'The minimum is {amount}.'**
  String walletErrorMinimum(String amount);

  /// No description provided for @walletErrorBalance.
  ///
  /// In en, this message translates to:
  /// **'That is more than your balance.'**
  String get walletErrorBalance;

  /// No description provided for @walletErrorNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a Cameroonian mobile number, e.g. 677 12 34 56.'**
  String get walletErrorNumber;

  /// No description provided for @walletErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The request could not be sent. Try again.'**
  String get walletErrorGeneric;

  /// No description provided for @inviteEarn.
  ///
  /// In en, this message translates to:
  /// **'Earn {amount} for every friend who signs up with your code.'**
  String inviteEarn(String amount);

  /// No description provided for @navSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get navSell;

  /// No description provided for @guestGateBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s free, and keeps your saved items, messages and orders in one place.'**
  String get guestGateBody;

  /// No description provided for @sellSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sell on Mambanda Market.'**
  String get sellSignInRequired;

  /// No description provided for @messageSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to message the seller.'**
  String get messageSignInRequired;

  /// No description provided for @guestAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Mambanda account'**
  String get guestAccountTitle;

  /// No description provided for @guestAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to buy, sell, message sellers and track your orders.'**
  String get guestAccountBody;

  /// No description provided for @guestWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mambanda Market 👋'**
  String get guestWelcome;

  /// No description provided for @messagesPickThread.
  ///
  /// In en, this message translates to:
  /// **'Pick a conversation to read it here.'**
  String get messagesPickThread;

  /// No description provided for @shareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied. Paste it anywhere to share.'**
  String get shareLinkCopied;

  /// No description provided for @shopShare.
  ///
  /// In en, this message translates to:
  /// **'Share shop'**
  String get shopShare;

  /// No description provided for @shopShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Shop on Mambanda Market} =1{1 item on Mambanda Market} other{{count} items on Mambanda Market}}'**
  String shopShareSubtitle(int count);

  /// No description provided for @shopShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share this shop. Please try again.'**
  String get shopShareFailed;

  /// No description provided for @searchShops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get searchShops;

  /// No description provided for @backToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get backToTop;

  /// No description provided for @shopItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items yet} =1{1 item} other{{count} items}}'**
  String shopItemCount(int count);

  /// No description provided for @locationDeniedWeb.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked for this site. Allow it from the icon beside the web address, then try again.'**
  String get locationDeniedWeb;

  /// No description provided for @shareCopyManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy this link to share it'**
  String get shareCopyManualTitle;

  /// Detail page: the category row label.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get detailCategory;

  /// Detail page: the seller offers a guarantee.
  ///
  /// In en, this message translates to:
  /// **'Seller warranty'**
  String get detailWarranty;

  /// No description provided for @detailInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock: {count}'**
  String detailInStock(int count);

  /// No description provided for @detailShowAllDetails.
  ///
  /// In en, this message translates to:
  /// **'Show all {count} details'**
  String detailShowAllDetails(int count);

  /// No description provided for @detailShowFewerDetails.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get detailShowFewerDetails;

  /// Detail page: sub-head over the true yes/no details.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get detailHighlights;

  /// Footnote under the details table.
  ///
  /// In en, this message translates to:
  /// **'Details provided by the seller.'**
  String get detailBySeller;

  /// No description provided for @detailDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get detailDescription;

  /// No description provided for @detailShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get detailShowMore;

  /// No description provided for @detailShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get detailShowLess;

  /// No description provided for @detailNoDescriptionYet.
  ///
  /// In en, this message translates to:
  /// **'The seller hasn\'t added a description.'**
  String get detailNoDescriptionYet;

  /// Chip beside a negotiable price that states an amount.
  ///
  /// In en, this message translates to:
  /// **'Negotiable'**
  String get detailNegotiableChip;

  /// Detail page action row: opens the shipping request. Makes no promise.
  ///
  /// In en, this message translates to:
  /// **'Delivery: ask Mambanda for a quote'**
  String get detailDeliveryQuote;

  /// No description provided for @detailBuyerTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you pay'**
  String get detailBuyerTipsTitle;

  /// No description provided for @detailBuyerTipsMore.
  ///
  /// In en, this message translates to:
  /// **'See all tips ({count})'**
  String detailBuyerTipsMore(int count);

  /// Default buyer tip for a product category without its own.
  ///
  /// In en, this message translates to:
  /// **'See and test the item before you pay.'**
  String get tipDefault1;

  /// No description provided for @tipDefault2.
  ///
  /// In en, this message translates to:
  /// **'Meet in a busy public place, in daylight.'**
  String get tipDefault2;

  /// No description provided for @tipDefault3.
  ///
  /// In en, this message translates to:
  /// **'Never send a Mobile Money deposit to someone you haven\'t met.'**
  String get tipDefault3;

  /// First buyer tip on an escrow-protected listing.
  ///
  /// In en, this message translates to:
  /// **'Protected purchase: pay in the app, never outside it.'**
  String get tipProtected;

  /// Bottom button for services: opens the chat.
  ///
  /// In en, this message translates to:
  /// **'Ask for a quote'**
  String get ctaQuote;

  /// Bottom button for jobs: opens the chat.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get ctaApply;

  /// Bottom button for property: opens the chat.
  ///
  /// In en, this message translates to:
  /// **'Ask for a visit'**
  String get ctaVisit;

  /// No description provided for @sellerPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private seller'**
  String get sellerPrivate;

  /// No description provided for @sellerShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get sellerShop;

  /// No description provided for @sellerShopVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified shop'**
  String get sellerShopVerified;

  /// No description provided for @sellerBusinessVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified business'**
  String get sellerBusinessVerified;

  /// Seller card: their active listings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing} other{{count} listings}}'**
  String sellerListings(int count);

  /// No description provided for @sellerMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {monthYear}'**
  String sellerMemberSince(String monthYear);

  /// Seller card: account under 30 days old.
  ///
  /// In en, this message translates to:
  /// **'New on Mambanda'**
  String get sellerNew;

  /// Seller card rating; only shown from 3 reviews.
  ///
  /// In en, this message translates to:
  /// **'{avg} · {count} reviews'**
  String sellerReviews(String avg, int count);

  /// No description provided for @sellerViewShop.
  ///
  /// In en, this message translates to:
  /// **'View shop'**
  String get sellerViewShop;

  /// Card: short tail after a negotiable price.
  ///
  /// In en, this message translates to:
  /// **'neg.'**
  String get priceNegShort;

  /// Card: a starting price, short form.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String priceFromShort(String price);

  /// No description provided for @createWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you selling?'**
  String get createWhatTitle;

  /// Create form: the listing kind under the category, tap to change.
  ///
  /// In en, this message translates to:
  /// **'{kind} · change'**
  String createKindLine(String kind);

  /// Category picker when filing a listing: the group itself, offered last.
  ///
  /// In en, this message translates to:
  /// **'Something else in {name}'**
  String categoryPickerSomethingElse(String name);

  /// No description provided for @createPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max}'**
  String createPhotoCount(int count, int max);

  /// No description provided for @createPhotoMax.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} photos.'**
  String createPhotoMax(int max);

  /// Badge on the first photo.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get createCoverBadge;

  /// No description provided for @createCoverHint.
  ///
  /// In en, this message translates to:
  /// **'The first photo is the cover.'**
  String get createCoverHint;

  /// No description provided for @createPhotoTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos that sell ({count})'**
  String createPhotoTipsTitle(int count);

  /// No description provided for @createPhotoMin.
  ///
  /// In en, this message translates to:
  /// **'Listings like this do best with at least {count} photos.'**
  String createPhotoMin(int count);

  /// No description provided for @createDetailsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} filled · buyers filter by these'**
  String createDetailsProgress(int done, int total);

  /// No description provided for @createDetailsMore.
  ///
  /// In en, this message translates to:
  /// **'More details (optional) · {count}'**
  String createDetailsMore(int count);

  /// Suffix on a detail that is not required but worth filling.
  ///
  /// In en, this message translates to:
  /// **'recommended'**
  String get createDetailsRecommended;

  /// No description provided for @createConditionPick.
  ///
  /// In en, this message translates to:
  /// **'Choose the condition'**
  String get createConditionPick;

  /// No description provided for @createTitleSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggested title: {title}'**
  String createTitleSuggestion(String title);

  /// No description provided for @createTitleUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get createTitleUse;

  /// No description provided for @createTitleUsed.
  ///
  /// In en, this message translates to:
  /// **'Title replaced'**
  String get createTitleUsed;

  /// No description provided for @createUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get createUndo;

  /// No description provided for @createDescPrompts.
  ///
  /// In en, this message translates to:
  /// **'Buyers often ask:'**
  String get createDescPrompts;

  /// Price field label from the category, e.g. Rent (FCFA).
  ///
  /// In en, this message translates to:
  /// **'{label} (FCFA)'**
  String createPriceLabelCustom(String label);

  /// No description provided for @createPriceCheck.
  ///
  /// In en, this message translates to:
  /// **'{price} for this item — is that right?'**
  String createPriceCheck(String price);

  /// No description provided for @createPriceCheckYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, publish'**
  String get createPriceCheckYes;

  /// No description provided for @createPriceCheckFix.
  ///
  /// In en, this message translates to:
  /// **'Change the price'**
  String get createPriceCheckFix;

  /// No description provided for @createLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Neighbourhood, town'**
  String get createLocationLabel;

  /// No description provided for @createLocationExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bonamoussadi, Douala'**
  String get createLocationExample;

  /// No description provided for @createEditNewDetails.
  ///
  /// In en, this message translates to:
  /// **'New: {category} listings now have details. Fill them in to show up in filters.'**
  String createEditNewDetails(String category);

  /// No description provided for @shareMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this listing'**
  String get shareMenuTitle;

  /// No description provided for @shareCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get shareCopyLink;

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get shareCopied;

  /// No description provided for @shareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Send on WhatsApp'**
  String get shareWhatsApp;

  /// No description provided for @shareFacebook.
  ///
  /// In en, this message translates to:
  /// **'Share on Facebook'**
  String get shareFacebook;

  /// No description provided for @shareMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options…'**
  String get shareMoreOptions;

  /// No description provided for @momoWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your approval'**
  String get momoWaitingTitle;

  /// No description provided for @momoWaitingBody.
  ///
  /// In en, this message translates to:
  /// **'Approve the MTN MoMo prompt on your phone (or dial *126#). This page updates by itself.'**
  String get momoWaitingBody;

  /// No description provided for @momoPaid.
  ///
  /// In en, this message translates to:
  /// **'Payment received.'**
  String get momoPaid;

  /// No description provided for @momoFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment was not completed: {reason}'**
  String momoFailed(String reason);

  /// No description provided for @shipCarriersTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery companies'**
  String get shipCarriersTitle;

  /// No description provided for @shipCarriersIntro.
  ///
  /// In en, this message translates to:
  /// **'Book directly with a verified delivery company.'**
  String get shipCarriersIntro;

  /// No description provided for @shipCarrierRiders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rider free right now} =1{1 rider available} other{{count} riders available}}'**
  String shipCarrierRiders(int count);

  /// No description provided for @shipCarrierEtaHours.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} h'**
  String shipCarrierEtaHours(int min, int max);

  /// No description provided for @shipCarrierBestPrice.
  ///
  /// In en, this message translates to:
  /// **'Best price'**
  String get shipCarrierBestPrice;

  /// No description provided for @shipCarrierBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked with {name}. They will confirm shortly.'**
  String shipCarrierBooked(String name);

  /// No description provided for @shipCarrierUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This company can no longer take this route. Choose another option.'**
  String get shipCarrierUnavailable;

  /// No description provided for @shipSummaryCarrier.
  ///
  /// In en, this message translates to:
  /// **'Delivery company'**
  String get shipSummaryCarrier;

  /// No description provided for @chatRiderLabel.
  ///
  /// In en, this message translates to:
  /// **'🛵 Rider'**
  String get chatRiderLabel;

  /// No description provided for @chatCourierTitle.
  ///
  /// In en, this message translates to:
  /// **'Your delivery'**
  String get chatCourierTitle;

  /// No description provided for @chatCourierHouse.
  ///
  /// In en, this message translates to:
  /// **'Mambanda Delivery'**
  String get chatCourierHouse;

  /// No description provided for @chatCourierCompany.
  ///
  /// In en, this message translates to:
  /// **'Delivery company'**
  String get chatCourierCompany;

  /// No description provided for @chatCourierPromise.
  ///
  /// In en, this message translates to:
  /// **'Expected by {date}'**
  String chatCourierPromise(String date);

  /// No description provided for @chatCourierDeliveredOn.
  ///
  /// In en, this message translates to:
  /// **'Delivered {date}'**
  String chatCourierDeliveredOn(String date);

  /// No description provided for @chatCourierLastPlace.
  ///
  /// In en, this message translates to:
  /// **'Last seen: {place}'**
  String chatCourierLastPlace(String place);

  /// No description provided for @chatCourierTrack.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get chatCourierTrack;

  /// No description provided for @chatCourierCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get chatCourierCall;

  /// No description provided for @chatCourierProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get chatCourierProduct;

  /// No description provided for @chatCourierNoContact.
  ///
  /// In en, this message translates to:
  /// **'This company has not listed a phone number yet. Track the delivery or write to us here.'**
  String get chatCourierNoContact;

  /// No description provided for @payDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get payDeliveryTitle;

  /// No description provided for @payBadgeCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get payBadgeCheapest;

  /// No description provided for @payBadgeFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get payBadgeFastest;

  /// No description provided for @payEtaSameDay.
  ///
  /// In en, this message translates to:
  /// **'Same day'**
  String get payEtaSameDay;

  /// No description provided for @payEtaDays.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} days'**
  String payEtaDays(int min, int max);

  /// No description provided for @payEtaSeller.
  ///
  /// In en, this message translates to:
  /// **'Arranged with the seller'**
  String get payEtaSeller;

  /// No description provided for @payDeliveryArea.
  ///
  /// In en, this message translates to:
  /// **'Neighbourhood (for an exact delivery price)'**
  String get payDeliveryArea;

  /// No description provided for @payDeliveryAreaNone.
  ///
  /// In en, this message translates to:
  /// **'Not in the list'**
  String get payDeliveryAreaNone;

  /// No description provided for @payDeliveryLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking delivery prices…'**
  String get payDeliveryLoading;

  /// No description provided for @payDeliverySellerOnly.
  ///
  /// In en, this message translates to:
  /// **'Mambanda delivery isn\'t priced for this address yet, so the seller delivers.'**
  String get payDeliverySellerOnly;

  /// No description provided for @payMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get payMethodCash;

  /// No description provided for @payProtectMomo.
  ///
  /// In en, this message translates to:
  /// **'Mambanda holds your money until you confirm the order arrived as described. Not happy? Open a dispute before release.'**
  String get payProtectMomo;

  /// No description provided for @payProtectCash.
  ///
  /// In en, this message translates to:
  /// **'You pay the courier on delivery. No Mambanda protection on cash orders.'**
  String get payProtectCash;

  /// No description provided for @payProtectDirect.
  ///
  /// In en, this message translates to:
  /// **'This shop is paid as soon as you pay.'**
  String get payProtectDirect;

  /// No description provided for @checkoutDeliveryLine.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get checkoutDeliveryLine;

  /// No description provided for @checkoutOrderCod.
  ///
  /// In en, this message translates to:
  /// **'Order, pay on delivery'**
  String get checkoutOrderCod;

  /// No description provided for @checkoutCodPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed. Pay the courier in cash when it arrives.'**
  String get checkoutCodPlaced;

  /// No description provided for @moneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your money'**
  String get moneyTitle;

  /// No description provided for @moneyHeldTitle.
  ///
  /// In en, this message translates to:
  /// **'Held by Mambanda'**
  String get moneyHeldTitle;

  /// No description provided for @moneyHeldBody.
  ///
  /// In en, this message translates to:
  /// **'The seller can see you paid, but can\'t touch the money until you confirm or the {days}-day window after delivery ends.'**
  String moneyHeldBody(int days);

  /// No description provided for @moneyFrozenTitle.
  ///
  /// In en, this message translates to:
  /// **'Frozen, dispute open'**
  String get moneyFrozenTitle;

  /// No description provided for @moneyFrozenBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody is paid while the desk looks into it. You\'ll hear back within 48 h in your support chat.'**
  String get moneyFrozenBody;

  /// No description provided for @moneyReleasedTitle.
  ///
  /// In en, this message translates to:
  /// **'Released to the seller'**
  String get moneyReleasedTitle;

  /// No description provided for @moneyReleasedBody.
  ///
  /// In en, this message translates to:
  /// **'Thanks for confirming. The seller has been paid.'**
  String get moneyReleasedBody;

  /// No description provided for @moneyCashTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay on delivery'**
  String get moneyCashTitle;

  /// No description provided for @moneyCashBody.
  ///
  /// In en, this message translates to:
  /// **'You pay the courier {amount} in cash. Cash orders aren\'t protected by Mambanda.'**
  String moneyCashBody(String amount);

  /// No description provided for @moneyAutoRelease.
  ///
  /// In en, this message translates to:
  /// **'Releases to the seller on its own on {date}, unless you open a dispute.'**
  String moneyAutoRelease(String date);

  /// No description provided for @stepWaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment'**
  String get stepWaitingPayment;

  /// No description provided for @stepPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get stepPaid;

  /// No description provided for @stepPaidCash.
  ///
  /// In en, this message translates to:
  /// **'Ordered, cash on delivery'**
  String get stepPaidCash;

  /// No description provided for @stepPacking.
  ///
  /// In en, this message translates to:
  /// **'Seller packing'**
  String get stepPacking;

  /// No description provided for @stepPackingBody.
  ///
  /// In en, this message translates to:
  /// **'The seller prepares it for the courier'**
  String get stepPackingBody;

  /// No description provided for @stepOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get stepOnTheWay;

  /// No description provided for @stepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get stepDelivered;

  /// No description provided for @stepDeliveredBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm within {days} days, or it releases on its own'**
  String stepDeliveredBody(int days);

  /// No description provided for @stepReleased.
  ///
  /// In en, this message translates to:
  /// **'Released to seller'**
  String get stepReleased;

  /// No description provided for @stepReleasedBody.
  ///
  /// In en, this message translates to:
  /// **'The seller is paid after commission'**
  String get stepReleasedBody;

  /// No description provided for @stepCashPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid in cash'**
  String get stepCashPaid;

  /// No description provided for @orderReleaseCta.
  ///
  /// In en, this message translates to:
  /// **'It arrived, release payment'**
  String get orderReleaseCta;

  /// No description provided for @orderDisputeCta.
  ///
  /// In en, this message translates to:
  /// **'Something\'s wrong'**
  String get orderDisputeCta;

  /// No description provided for @orderOpenSupportChat.
  ///
  /// In en, this message translates to:
  /// **'Open the support chat'**
  String get orderOpenSupportChat;

  /// No description provided for @disputeTitle.
  ///
  /// In en, this message translates to:
  /// **'What went wrong?'**
  String get disputeTitle;

  /// No description provided for @disputeNotArrived.
  ///
  /// In en, this message translates to:
  /// **'It never arrived'**
  String get disputeNotArrived;

  /// No description provided for @disputeNotAsDescribed.
  ///
  /// In en, this message translates to:
  /// **'Not as described'**
  String get disputeNotAsDescribed;

  /// No description provided for @disputeDamaged.
  ///
  /// In en, this message translates to:
  /// **'Arrived damaged'**
  String get disputeDamaged;

  /// No description provided for @disputeWrongItem.
  ///
  /// In en, this message translates to:
  /// **'Wrong item'**
  String get disputeWrongItem;

  /// No description provided for @disputeOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get disputeOther;

  /// No description provided for @disputeDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us more (optional)'**
  String get disputeDetailsHint;

  /// No description provided for @disputeSubmit.
  ///
  /// In en, this message translates to:
  /// **'Freeze payment and contact Mambanda'**
  String get disputeSubmit;

  /// No description provided for @disputeOpened.
  ///
  /// In en, this message translates to:
  /// **'Payment frozen. We\'ll answer in your support chat.'**
  String get disputeOpened;

  /// No description provided for @salesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get salesTitle;

  /// No description provided for @salesOpen.
  ///
  /// In en, this message translates to:
  /// **'Sales and withdrawals'**
  String get salesOpen;

  /// No description provided for @salesRangeWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get salesRangeWeek;

  /// No description provided for @salesRangeMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get salesRangeMonth;

  /// No description provided for @salesRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get salesRangeAll;

  /// No description provided for @salesAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get salesAvailable;

  /// No description provided for @salesAvailableHint.
  ///
  /// In en, this message translates to:
  /// **'FCFA · ready to withdraw'**
  String get salesAvailableHint;

  /// No description provided for @salesHeld.
  ///
  /// In en, this message translates to:
  /// **'Held'**
  String get salesHeld;

  /// No description provided for @salesHeldHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{FCFA · nothing on the way} =1{FCFA · 1 order on the way} other{FCFA · {count} orders on the way}}'**
  String salesHeldHint(int count);

  /// No description provided for @salesWithdrawCta.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to MoMo'**
  String get salesWithdrawCta;

  /// No description provided for @salesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order} other{{count} orders}}'**
  String salesCount(int count);

  /// No description provided for @salesStateHeld.
  ///
  /// In en, this message translates to:
  /// **'Held'**
  String get salesStateHeld;

  /// No description provided for @salesStateReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get salesStateReleased;

  /// No description provided for @salesStateFrozen.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get salesStateFrozen;

  /// No description provided for @salesStateRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get salesStateRefunded;

  /// No description provided for @salesStateCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get salesStateCash;

  /// No description provided for @salesStateUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get salesStateUnpaid;

  /// No description provided for @salesFootnote.
  ///
  /// In en, this message translates to:
  /// **'Commission {percent}% per sale, shown on every order. Mambanda delivery is paid to the courier and never counted as your sale.'**
  String salesFootnote(String percent);

  /// No description provided for @salesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sales in this period yet.'**
  String get salesEmpty;

  /// No description provided for @salesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your sales. Pull to try again.'**
  String get salesLoadError;

  /// No description provided for @withdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdrawTitle;

  /// No description provided for @withdrawAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available: {amount}'**
  String withdrawAvailable(String amount);

  /// No description provided for @withdrawAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get withdrawAll;

  /// No description provided for @withdrawFee.
  ///
  /// In en, this message translates to:
  /// **'Transfer fee'**
  String get withdrawFee;

  /// No description provided for @withdrawYouReceive.
  ///
  /// In en, this message translates to:
  /// **'You receive'**
  String get withdrawYouReceive;

  /// No description provided for @withdrawRules.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals over {limit} in a day are checked by the desk first. New payout numbers wait {hours} h.'**
  String withdrawRules(String limit, int hours);

  /// No description provided for @withdrawCta.
  ///
  /// In en, this message translates to:
  /// **'Withdraw {amount}'**
  String withdrawCta(String amount);

  /// No description provided for @withdrawAddNumber.
  ///
  /// In en, this message translates to:
  /// **'Add a MoMo number'**
  String get withdrawAddNumber;

  /// No description provided for @withdrawNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile money number'**
  String get withdrawNumberLabel;

  /// No description provided for @withdrawSaveNumber.
  ///
  /// In en, this message translates to:
  /// **'Save number'**
  String get withdrawSaveNumber;

  /// No description provided for @withdrawNumberChecked.
  ///
  /// In en, this message translates to:
  /// **'Account name: {name} · checked by MTN'**
  String withdrawNumberChecked(String name);

  /// No description provided for @withdrawNumberUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked by MTN: the desk confirms the payout'**
  String get withdrawNumberUnchecked;

  /// No description provided for @withdrawNumberWaiting.
  ///
  /// In en, this message translates to:
  /// **'New number: usable from {date}'**
  String withdrawNumberWaiting(String date);

  /// No description provided for @withdrawOrangeNote.
  ///
  /// In en, this message translates to:
  /// **'Orange Money withdrawals are sent by the desk.'**
  String get withdrawOrangeNote;

  /// No description provided for @withdrawSentTitle.
  ///
  /// In en, this message translates to:
  /// **'{amount} on its way'**
  String withdrawSentTitle(String amount);

  /// No description provided for @withdrawSentBody.
  ///
  /// In en, this message translates to:
  /// **'Usually lands in a few minutes. Reference {ref}.'**
  String withdrawSentBody(String ref);

  /// No description provided for @withdrawQueuedTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal requested'**
  String get withdrawQueuedTitle;

  /// No description provided for @withdrawQueuedReview.
  ///
  /// In en, this message translates to:
  /// **'The desk checks it first, usually the same day. Reference {ref}.'**
  String withdrawQueuedReview(String ref);

  /// No description provided for @withdrawQueuedHold.
  ///
  /// In en, this message translates to:
  /// **'It goes out when your new number\'s waiting period ends ({date}). Reference {ref}.'**
  String withdrawQueuedHold(String date, String ref);

  /// No description provided for @withdrawBack.
  ///
  /// In en, this message translates to:
  /// **'Back to sales'**
  String get withdrawBack;

  /// No description provided for @withdrawTooLow.
  ///
  /// In en, this message translates to:
  /// **'The smallest withdrawal is {amount}'**
  String withdrawTooLow(String amount);

  /// No description provided for @withdrawTooHigh.
  ///
  /// In en, this message translates to:
  /// **'That\'s more than your available balance'**
  String get withdrawTooHigh;

  /// No description provided for @withdrawNoNumber.
  ///
  /// In en, this message translates to:
  /// **'Add a number to withdraw to'**
  String get withdrawNoNumber;

  /// No description provided for @orderCashReceived.
  ///
  /// In en, this message translates to:
  /// **'Cash received'**
  String get orderCashReceived;

  /// No description provided for @orderCashReceivedDone.
  ///
  /// In en, this message translates to:
  /// **'Recorded. The order is complete.'**
  String get orderCashReceivedDone;

  /// No description provided for @boostSponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get boostSponsored;

  /// No description provided for @homeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get homeFeatured;

  /// No description provided for @coinsTitle.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get coinsTitle;

  /// No description provided for @coinsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} coins'**
  String coinsCount(Object count);

  /// No description provided for @coinsCardHelp.
  ///
  /// In en, this message translates to:
  /// **'For boosts. Coins don\'t cash out.'**
  String get coinsCardHelp;

  /// No description provided for @coinsTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get coinsTopUp;

  /// No description provided for @coinsBoostListing.
  ///
  /// In en, this message translates to:
  /// **'Boost a listing'**
  String get coinsBoostListing;

  /// No description provided for @coinsMyBoosts.
  ///
  /// In en, this message translates to:
  /// **'My boosts ({count})'**
  String coinsMyBoosts(Object count);

  /// No description provided for @earningsTitle.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earningsTitle;

  /// No description provided for @earningsHelp.
  ///
  /// In en, this message translates to:
  /// **'From referrals and sales. Withdraw to MoMo from {amount}.'**
  String earningsHelp(String amount);

  /// No description provided for @earningsToCoins.
  ///
  /// In en, this message translates to:
  /// **'Turn into coins'**
  String get earningsToCoins;

  /// No description provided for @walletRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get walletRecent;

  /// No description provided for @coinsEntryTopup.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get coinsEntryTopup;

  /// No description provided for @coinsEntryBoost.
  ///
  /// In en, this message translates to:
  /// **'Boost'**
  String get coinsEntryBoost;

  /// No description provided for @coinsEntryRefund.
  ///
  /// In en, this message translates to:
  /// **'Unused boost days returned'**
  String get coinsEntryRefund;

  /// No description provided for @coinsEntryConvert.
  ///
  /// In en, this message translates to:
  /// **'From your earnings'**
  String get coinsEntryConvert;

  /// No description provided for @coinsEntryBonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus from Mambanda'**
  String get coinsEntryBonus;

  /// No description provided for @coinsEntryAdjust.
  ///
  /// In en, this message translates to:
  /// **'Correction'**
  String get coinsEntryAdjust;

  /// No description provided for @earningsEntryConvert.
  ///
  /// In en, this message translates to:
  /// **'Turned into coins'**
  String get earningsEntryConvert;

  /// No description provided for @convertTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn earnings into coins'**
  String get convertTitle;

  /// No description provided for @convertHelp.
  ///
  /// In en, this message translates to:
  /// **'You get {percent}% more coins than buying them. This can\'t be undone, and coins don\'t cash out.'**
  String convertHelp(String percent);

  /// No description provided for @convertAmount.
  ///
  /// In en, this message translates to:
  /// **'Earnings to convert'**
  String get convertAmount;

  /// No description provided for @convertPreview.
  ///
  /// In en, this message translates to:
  /// **'You get {count} coins'**
  String convertPreview(Object count);

  /// No description provided for @convertSubmit.
  ///
  /// In en, this message translates to:
  /// **'Turn into {count} coins'**
  String convertSubmit(Object count);

  /// No description provided for @convertDone.
  ///
  /// In en, this message translates to:
  /// **'+{count} coins added'**
  String convertDone(Object count);

  /// No description provided for @convertErrorMinimum.
  ///
  /// In en, this message translates to:
  /// **'Enter at least {amount}'**
  String convertErrorMinimum(String amount);

  /// No description provided for @topUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Top up coins'**
  String get topUpTitle;

  /// No description provided for @topUpPick.
  ///
  /// In en, this message translates to:
  /// **'Pick a pack. Bigger packs come with bonus coins.'**
  String get topUpPick;

  /// No description provided for @topUpBonus.
  ///
  /// In en, this message translates to:
  /// **'+{count} bonus'**
  String topUpBonus(Object count);

  /// No description provided for @topUpPayWith.
  ///
  /// In en, this message translates to:
  /// **'Pay with'**
  String get topUpPayWith;

  /// No description provided for @topUpNumber.
  ///
  /// In en, this message translates to:
  /// **'Number to charge'**
  String get topUpNumber;

  /// No description provided for @topUpPay.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String topUpPay(String amount);

  /// No description provided for @topUpOrangeSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get topUpOrangeSoon;

  /// No description provided for @topUpApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve on your phone'**
  String get topUpApproveTitle;

  /// No description provided for @topUpApproveBody.
  ///
  /// In en, this message translates to:
  /// **'Dial *126# or open the {method} prompt and enter your PIN. We add the coins the moment the payment clears.'**
  String topUpApproveBody(String method);

  /// No description provided for @topUpLeave.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen: the coins arrive either way.'**
  String get topUpLeave;

  /// No description provided for @topUpDone.
  ///
  /// In en, this message translates to:
  /// **'+{count} coins'**
  String topUpDone(Object count);

  /// No description provided for @topUpReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt {receipt} is in your notifications.'**
  String topUpReceipt(String receipt);

  /// No description provided for @topUpSandbox.
  ///
  /// In en, this message translates to:
  /// **'Test mode: no money was taken.'**
  String get topUpSandbox;

  /// No description provided for @topUpFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through'**
  String get topUpFailed;

  /// No description provided for @topUpTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get topUpTryAgain;

  /// No description provided for @topUpBackToWallet.
  ///
  /// In en, this message translates to:
  /// **'Back to wallet'**
  String get topUpBackToWallet;

  /// No description provided for @topUpErrorNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid MTN MoMo number'**
  String get topUpErrorNumber;

  /// No description provided for @boostTitle.
  ///
  /// In en, this message translates to:
  /// **'Boost a listing'**
  String get boostTitle;

  /// No description provided for @boostChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get boostChange;

  /// No description provided for @boostPickListing.
  ///
  /// In en, this message translates to:
  /// **'Choose one of your live listings'**
  String get boostPickListing;

  /// No description provided for @boostNoListings.
  ///
  /// In en, this message translates to:
  /// **'You have no live listing to boost yet.'**
  String get boostNoListings;

  /// No description provided for @boostWhere.
  ///
  /// In en, this message translates to:
  /// **'Where should it show?'**
  String get boostWhere;

  /// No description provided for @boostKindTopSearch.
  ///
  /// In en, this message translates to:
  /// **'Top of search'**
  String get boostKindTopSearch;

  /// No description provided for @boostKindTopSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'First in results for its category and searches'**
  String get boostKindTopSearchDesc;

  /// No description provided for @boostKindHome.
  ///
  /// In en, this message translates to:
  /// **'Home feature'**
  String get boostKindHome;

  /// No description provided for @boostKindHomeDesc.
  ///
  /// In en, this message translates to:
  /// **'In the Featured row on the home screen'**
  String get boostKindHomeDesc;

  /// No description provided for @boostKindHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get boostKindHighlight;

  /// No description provided for @boostKindHighlightDesc.
  ///
  /// In en, this message translates to:
  /// **'Lime border and badge wherever it appears'**
  String get boostKindHighlightDesc;

  /// No description provided for @boostPerDay.
  ///
  /// In en, this message translates to:
  /// **'{count} coins/day'**
  String boostPerDay(Object count);

  /// No description provided for @boostHowLong.
  ///
  /// In en, this message translates to:
  /// **'How long?'**
  String get boostHowLong;

  /// No description provided for @boostDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String boostDays(int count);

  /// No description provided for @boostEstViews.
  ///
  /// In en, this message translates to:
  /// **'Estimated extra views'**
  String get boostEstViews;

  /// No description provided for @boostShownTo.
  ///
  /// In en, this message translates to:
  /// **'Shown to'**
  String get boostShownTo;

  /// No description provided for @boostShownToCity.
  ///
  /// In en, this message translates to:
  /// **'Buyers in {city}'**
  String boostShownToCity(String city);

  /// No description provided for @boostShownToAll.
  ///
  /// In en, this message translates to:
  /// **'Buyers everywhere'**
  String get boostShownToAll;

  /// No description provided for @boostCoinsAfter.
  ///
  /// In en, this message translates to:
  /// **'Your coins after'**
  String get boostCoinsAfter;

  /// No description provided for @boostShortBy.
  ///
  /// In en, this message translates to:
  /// **'short by {count}'**
  String boostShortBy(Object count);

  /// No description provided for @boostFinePrint.
  ///
  /// In en, this message translates to:
  /// **'Boosted listings carry a small \"Sponsored\" tag. If the listing is removed or rejected, unused days come back as coins.'**
  String get boostFinePrint;

  /// No description provided for @boostBuy.
  ///
  /// In en, this message translates to:
  /// **'Boost for {count} coins'**
  String boostBuy(Object count);

  /// No description provided for @boostNeedTopUp.
  ///
  /// In en, this message translates to:
  /// **'Need {count} coins · Top up'**
  String boostNeedTopUp(Object count);

  /// No description provided for @boostExtends.
  ///
  /// In en, this message translates to:
  /// **'Already boosted: this adds days to it.'**
  String get boostExtends;

  /// No description provided for @boostResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Boost results'**
  String get boostResultsTitle;

  /// No description provided for @boostStateLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get boostStateLive;

  /// No description provided for @boostStatePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused · days kept'**
  String get boostStatePaused;

  /// No description provided for @boostStateEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get boostStateEnded;

  /// No description provided for @boostDayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String boostDayOf(int day, int total);

  /// No description provided for @boostEndsOn.
  ///
  /// In en, this message translates to:
  /// **'ends {date}'**
  String boostEndsOn(String date);

  /// No description provided for @boostStatViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get boostStatViews;

  /// No description provided for @boostStatChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get boostStatChats;

  /// No description provided for @boostStatOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get boostStatOrders;

  /// No description provided for @boostVsUsual.
  ///
  /// In en, this message translates to:
  /// **'{times}× usual'**
  String boostVsUsual(String times);

  /// No description provided for @boostViewsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Views per day'**
  String get boostViewsPerDay;

  /// No description provided for @boostViewsNote.
  ///
  /// In en, this message translates to:
  /// **'Lime = boosted days. Views are real people only; bots are not counted.'**
  String get boostViewsNote;

  /// No description provided for @boostPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get boostPause;

  /// No description provided for @boostResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get boostResume;

  /// No description provided for @boostExtend.
  ///
  /// In en, this message translates to:
  /// **'Extend'**
  String get boostExtend;

  /// No description provided for @boostExtendTitle.
  ///
  /// In en, this message translates to:
  /// **'Add days'**
  String get boostExtendTitle;

  /// No description provided for @boostRefunded.
  ///
  /// In en, this message translates to:
  /// **'{count} coins refunded'**
  String boostRefunded(Object count);

  /// No description provided for @boostUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Boosts are not available yet.'**
  String get boostUnavailable;

  /// No description provided for @boostListingInactive.
  ///
  /// In en, this message translates to:
  /// **'Only a listing that is live can be boosted.'**
  String get boostListingInactive;

  /// No description provided for @boostEnded.
  ///
  /// In en, this message translates to:
  /// **'This boost has ended.'**
  String get boostEnded;

  /// No description provided for @boostNone.
  ///
  /// In en, this message translates to:
  /// **'No boosts yet. Boost a listing to show it to more buyers.'**
  String get boostNone;

  /// No description provided for @sellerDashBoost.
  ///
  /// In en, this message translates to:
  /// **'Boost'**
  String get sellerDashBoost;

  /// No description provided for @addrPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a place'**
  String get addrPickTitle;

  /// No description provided for @addrPickToTitle.
  ///
  /// In en, this message translates to:
  /// **'Where should it go?'**
  String get addrPickToTitle;

  /// No description provided for @addrPickFromTitle.
  ///
  /// In en, this message translates to:
  /// **'Where is it now?'**
  String get addrPickFromTitle;

  /// No description provided for @addrSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Quarter, street or landmark'**
  String get addrSearchHint;

  /// No description provided for @addrUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get addrUseMyLocation;

  /// No description provided for @addrLocating.
  ///
  /// In en, this message translates to:
  /// **'Finding you…'**
  String get addrLocating;

  /// No description provided for @addrLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Search for the place instead.'**
  String get addrLocationFailed;

  /// No description provided for @addrSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved addresses'**
  String get addrSaved;

  /// No description provided for @addrNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing found. Try another spelling or a landmark nearby.'**
  String get addrNoResults;

  /// No description provided for @addrSuggest.
  ///
  /// In en, this message translates to:
  /// **'Not listed? Suggest “{name}”'**
  String addrSuggest(String name);

  /// No description provided for @addrSuggested.
  ///
  /// In en, this message translates to:
  /// **'Thanks. We\'ll add it after a quick check.'**
  String get addrSuggested;

  /// No description provided for @addrMovePin.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin on the door'**
  String get addrMovePin;

  /// No description provided for @addrFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding the place…'**
  String get addrFinding;

  /// No description provided for @addrStreet.
  ///
  /// In en, this message translates to:
  /// **'Street (optional)'**
  String get addrStreet;

  /// No description provided for @addrDetails.
  ///
  /// In en, this message translates to:
  /// **'Directions for the rider'**
  String get addrDetails;

  /// No description provided for @addrDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Behind the Total station, blue gate'**
  String get addrDetailsHint;

  /// No description provided for @addrSaveAs.
  ///
  /// In en, this message translates to:
  /// **'Save as'**
  String get addrSaveAs;

  /// No description provided for @addrHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get addrHome;

  /// No description provided for @addrWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get addrWork;

  /// No description provided for @addrShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get addrShop;

  /// No description provided for @addrDontSave.
  ///
  /// In en, this message translates to:
  /// **'Don\'t save'**
  String get addrDontSave;

  /// No description provided for @addrUseThis.
  ///
  /// In en, this message translates to:
  /// **'Use this place'**
  String get addrUseThis;

  /// No description provided for @addrChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get addrChange;

  /// No description provided for @addrBookTitle.
  ///
  /// In en, this message translates to:
  /// **'My addresses'**
  String get addrBookTitle;

  /// No description provided for @addrBookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Home, work and other places you send to'**
  String get addrBookSubtitle;

  /// No description provided for @addrAdd.
  ///
  /// In en, this message translates to:
  /// **'Add an address'**
  String get addrAdd;

  /// No description provided for @addrEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved addresses yet. Save Home or Work and delivery prices show in one tap.'**
  String get addrEmpty;

  /// No description provided for @addrDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get addrDefault;

  /// No description provided for @addrMakeDefault.
  ///
  /// In en, this message translates to:
  /// **'Make default'**
  String get addrMakeDefault;

  /// No description provided for @addrEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get addrEdit;

  /// No description provided for @addrDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get addrDelete;

  /// No description provided for @addrDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this address?'**
  String get addrDeleteConfirm;

  /// No description provided for @addrCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get addrCancel;

  /// No description provided for @addrSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the address. Try again.'**
  String get addrSaveFailed;

  /// No description provided for @addrShopPickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Shop pickup address'**
  String get addrShopPickupTitle;

  /// No description provided for @addrShopPickupHint.
  ///
  /// In en, this message translates to:
  /// **'Where riders collect your orders'**
  String get addrShopPickupHint;

  /// No description provided for @addrShopPickupNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set: buyers only see your city'**
  String get addrShopPickupNotSet;

  /// No description provided for @addrShopPickupSaved.
  ///
  /// In en, this message translates to:
  /// **'Pickup address saved'**
  String get addrShopPickupSaved;

  /// No description provided for @addrOffline.
  ///
  /// In en, this message translates to:
  /// **'The map needs a connection. You can still search.'**
  String get addrOffline;

  /// No description provided for @shipFromShop.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s shop · {place}'**
  String shipFromShop(String place);

  /// No description provided for @shipFromSeller.
  ///
  /// In en, this message translates to:
  /// **'From the seller'**
  String get shipFromSeller;

  /// No description provided for @shipChooseTo.
  ///
  /// In en, this message translates to:
  /// **'Choose where it goes'**
  String get shipChooseTo;

  /// No description provided for @shipChooseFrom.
  ///
  /// In en, this message translates to:
  /// **'Choose where it is'**
  String get shipChooseFrom;

  /// No description provided for @shipOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ways to send it'**
  String get shipOptionsTitle;

  /// No description provided for @shipOptionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Prices are paid on delivery. The time is a promise from the carrier.'**
  String get shipOptionsIntro;

  /// No description provided for @shipBadgeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get shipBadgeRecommended;

  /// No description provided for @shipBadgeCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get shipBadgeCheapest;

  /// No description provided for @shipBadgeFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get shipBadgeFastest;

  /// No description provided for @shipBadgeSellerCourier.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s courier'**
  String get shipBadgeSellerCourier;

  /// No description provided for @shipDiscountLine.
  ///
  /// In en, this message translates to:
  /// **'{label}: −{amount}'**
  String shipDiscountLine(String label, String amount);

  /// No description provided for @shipItemLine.
  ///
  /// In en, this message translates to:
  /// **'{item} · {size}'**
  String shipItemLine(String item, String size);

  /// No description provided for @shipEditItem.
  ///
  /// In en, this message translates to:
  /// **'Change item or size'**
  String get shipEditItem;

  /// No description provided for @shipManualOption.
  ///
  /// In en, this message translates to:
  /// **'Ask the desk for a price'**
  String get shipManualOption;

  /// No description provided for @shipNoPriceYet.
  ///
  /// In en, this message translates to:
  /// **'No instant price for this route yet. The desk replies in the chat, usually within the hour.'**
  String get shipNoPriceYet;

  /// No description provided for @shipReceiverTitle.
  ///
  /// In en, this message translates to:
  /// **'Who receives it'**
  String get shipReceiverTitle;

  /// No description provided for @shipReceiverNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Receiver\'s name'**
  String get shipReceiverNameLabel;

  /// No description provided for @shipReceiverPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Receiver\'s phone'**
  String get shipReceiverPhoneLabel;

  /// No description provided for @shipRiderDirectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Directions for the rider'**
  String get shipRiderDirectionsLabel;

  /// No description provided for @shipRiderDirectionsHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: gate colour, floor, a landmark nearby'**
  String get shipRiderDirectionsHint;

  /// No description provided for @shipSenderTitle.
  ///
  /// In en, this message translates to:
  /// **'Who hands it over'**
  String get shipSenderTitle;

  /// No description provided for @shipSellerContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s contact (optional)'**
  String get shipSellerContactTitle;

  /// No description provided for @shipPickupDirectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Directions at pickup'**
  String get shipPickupDirectionsLabel;

  /// No description provided for @shipPickupDirectionsHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: shop name, stall number, a landmark'**
  String get shipPickupDirectionsHint;

  /// No description provided for @shipDeliverTo.
  ///
  /// In en, this message translates to:
  /// **'Delivering to'**
  String get shipDeliverTo;

  /// No description provided for @shipPickUpFrom.
  ///
  /// In en, this message translates to:
  /// **'Picking up from'**
  String get shipPickUpFrom;

  /// No description provided for @createPhotoTapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo to crop, rotate or adjust it.'**
  String get createPhotoTapToEdit;

  /// No description provided for @createPhotoEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit photo'**
  String get createPhotoEdit;

  /// No description provided for @createPhotoEditLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this photo for editing.'**
  String get createPhotoEditLoadFailed;

  /// No description provided for @createPhotoEditHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo to edit it. Hold and drag to reorder; the first one is the cover.'**
  String get createPhotoEditHint;

  /// No description provided for @createPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get createPreview;

  /// No description provided for @createPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'This is how buyers will see your listing.'**
  String get createPreviewNote;

  /// No description provided for @createPreviewBack.
  ///
  /// In en, this message translates to:
  /// **'Back to edit'**
  String get createPreviewBack;

  /// No description provided for @createPreviewPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get createPreviewPublish;

  /// No description provided for @createShowExample.
  ///
  /// In en, this message translates to:
  /// **'Show me a good example'**
  String get createShowExample;

  /// No description provided for @exampleTitle.
  ///
  /// In en, this message translates to:
  /// **'A good listing'**
  String get exampleTitle;

  /// No description provided for @exampleIntro.
  ///
  /// In en, this message translates to:
  /// **'What a strong listing in {category} looks like, next to yours.'**
  String exampleIntro(String category);

  /// No description provided for @exampleIntroGeneric.
  ///
  /// In en, this message translates to:
  /// **'What a strong listing looks like, next to yours.'**
  String get exampleIntroGeneric;

  /// No description provided for @exampleGood.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get exampleGood;

  /// No description provided for @exampleYours.
  ///
  /// In en, this message translates to:
  /// **'Your draft'**
  String get exampleYours;

  /// No description provided for @exampleNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not filled in yet'**
  String get exampleNotYet;

  /// No description provided for @examplePrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get examplePrice;

  /// No description provided for @photoEditorCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop & rotate'**
  String get photoEditorCrop;

  /// No description provided for @photoEditorAdjust.
  ///
  /// In en, this message translates to:
  /// **'Brightness & contrast'**
  String get photoEditorAdjust;

  /// No description provided for @photoEditorAi.
  ///
  /// In en, this message translates to:
  /// **'AI editing'**
  String get photoEditorAi;

  /// No description provided for @photoEditorRemoveBg.
  ///
  /// In en, this message translates to:
  /// **'Remove background'**
  String get photoEditorRemoveBg;

  /// No description provided for @photoEditorEnhance.
  ///
  /// In en, this message translates to:
  /// **'Enhance'**
  String get photoEditorEnhance;

  /// No description provided for @photoEditorComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get photoEditorComingSoon;

  /// No description provided for @photoEditorDone.
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get photoEditorDone;

  /// No description provided for @photoEditorFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the edited photo.'**
  String get photoEditorFailed;

  /// No description provided for @shipPayTitle.
  ///
  /// In en, this message translates to:
  /// **'What you\'ll pay'**
  String get shipPayTitle;

  /// No description provided for @shipPayItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get shipPayItem;

  /// No description provided for @shipPayDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get shipPayDelivery;

  /// No description provided for @shipPayItemAgreed.
  ///
  /// In en, this message translates to:
  /// **'As agreed with the seller'**
  String get shipPayItemAgreed;

  /// No description provided for @shipPayTotalDoor.
  ///
  /// In en, this message translates to:
  /// **'Total at your door'**
  String get shipPayTotalDoor;

  /// No description provided for @shipPayDoorNote.
  ///
  /// In en, this message translates to:
  /// **'Cash or MoMo to the rider when it arrives. Nothing to pay before.'**
  String get shipPayDoorNote;

  /// No description provided for @shipPayDoorNoteAgreed.
  ///
  /// In en, this message translates to:
  /// **'At your door you pay the rider the delivery plus the item price you agreed with the seller. Nothing to pay before.'**
  String get shipPayDoorNoteAgreed;

  /// No description provided for @shipPayDeliveryLater.
  ///
  /// In en, this message translates to:
  /// **'The desk confirms the delivery price in the chat. You still pay the item and the delivery together at your door.'**
  String get shipPayDeliveryLater;

  /// No description provided for @shipWhenTitle.
  ///
  /// In en, this message translates to:
  /// **'When you pay'**
  String get shipWhenTitle;

  /// No description provided for @shipWhenNow.
  ///
  /// In en, this message translates to:
  /// **'Now: nothing to pay'**
  String get shipWhenNow;

  /// No description provided for @shipWhenPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup: the rider collects it from the seller'**
  String get shipWhenPickup;

  /// No description provided for @shipWhenDoor.
  ///
  /// In en, this message translates to:
  /// **'At your door: you pay {amount} and check the item'**
  String shipWhenDoor(String amount);

  /// No description provided for @shipWhenDoorAgreed.
  ///
  /// In en, this message translates to:
  /// **'At your door: you pay the delivery and the item, then check it'**
  String get shipWhenDoorAgreed;

  /// No description provided for @shipConfirmPayDoor.
  ///
  /// In en, this message translates to:
  /// **'Confirm · pay {amount} at the door'**
  String shipConfirmPayDoor(String amount);

  /// No description provided for @photoEditorApplyCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get photoEditorApplyCrop;

  /// No description provided for @photoEditorRotateLeft.
  ///
  /// In en, this message translates to:
  /// **'Rotate left'**
  String get photoEditorRotateLeft;

  /// No description provided for @photoEditorRotateRight.
  ///
  /// In en, this message translates to:
  /// **'Rotate right'**
  String get photoEditorRotateRight;

  /// No description provided for @photoEditorAspectFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get photoEditorAspectFree;

  /// No description provided for @photoEditorAspectSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get photoEditorAspectSquare;

  /// No description provided for @photoEditorReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get photoEditorReset;

  /// No description provided for @photoEditorBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get photoEditorBrightness;

  /// No description provided for @photoEditorContrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get photoEditorContrast;

  /// No description provided for @exampleCoverCaption.
  ///
  /// In en, this message translates to:
  /// **'Cover photo: one item, centred, plain light background, daylight.'**
  String get exampleCoverCaption;

  /// No description provided for @shipPayItemDirect.
  ///
  /// In en, this message translates to:
  /// **'Paid to the seller directly'**
  String get shipPayItemDirect;

  /// No description provided for @shipPayCashFee.
  ///
  /// In en, this message translates to:
  /// **'Cash handling'**
  String get shipPayCashFee;

  /// No description provided for @shipPayDirectNote.
  ///
  /// In en, this message translates to:
  /// **'The rider collects only the delivery. Pay the seller as you agreed with them. Mambanda can\'t refund money paid outside the app.'**
  String get shipPayDirectNote;

  /// No description provided for @shipWhenDoorDeliveryOnly.
  ///
  /// In en, this message translates to:
  /// **'At your door: you pay {amount} for the delivery'**
  String shipWhenDoorDeliveryOnly(String amount);

  /// No description provided for @shipWayTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to pay for the item?'**
  String get shipWayTitle;

  /// No description provided for @shipWayDoor.
  ///
  /// In en, this message translates to:
  /// **'At the door'**
  String get shipWayDoor;

  /// No description provided for @shipWayDoorBody.
  ///
  /// In en, this message translates to:
  /// **'Cash or MoMo to the rider. Mambanda pays the seller after.'**
  String get shipWayDoorBody;

  /// No description provided for @shipWayDirect.
  ///
  /// In en, this message translates to:
  /// **'I pay the seller directly'**
  String get shipWayDirect;

  /// No description provided for @shipWayDirectBody.
  ///
  /// In en, this message translates to:
  /// **'The rider collects only the delivery. Mambanda can\'t refund money paid outside the app.'**
  String get shipWayDirectBody;

  /// No description provided for @payModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Get paid for deliveries'**
  String get payModeTitle;

  /// No description provided for @payModeHint.
  ///
  /// In en, this message translates to:
  /// **'How buyers pay for items a rider brings them'**
  String get payModeHint;

  /// No description provided for @payModeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set: buyers pay you directly'**
  String get payModeNotSet;

  /// No description provided for @payModeSelfShort.
  ///
  /// In en, this message translates to:
  /// **'Buyers pay you directly'**
  String get payModeSelfShort;

  /// No description provided for @payModeCollectsTo.
  ///
  /// In en, this message translates to:
  /// **'Mambanda collects for you · paid to {number}'**
  String payModeCollectsTo(String number);

  /// No description provided for @payModeIntro.
  ///
  /// In en, this message translates to:
  /// **'Buyers far away can only order from you if they know how to pay. Choose how you get your money when a rider delivers your product.'**
  String get payModeIntro;

  /// No description provided for @payModeCollect.
  ///
  /// In en, this message translates to:
  /// **'Mambanda collects for me'**
  String get payModeCollect;

  /// No description provided for @payModeCollectBody.
  ///
  /// In en, this message translates to:
  /// **'The rider collects the item price at the buyer\'s door. Mambanda sends it to your mobile money within 24 hours of delivery.'**
  String get payModeCollectBody;

  /// No description provided for @payModeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get payModeRecommended;

  /// No description provided for @payModeSelf.
  ///
  /// In en, this message translates to:
  /// **'I\'ll arrange payment myself'**
  String get payModeSelf;

  /// No description provided for @payModeSelfBody.
  ///
  /// In en, this message translates to:
  /// **'Buyers pay you directly, before or at pickup. The rider collects only the delivery. Fewer buyers will order.'**
  String get payModeSelfBody;

  /// No description provided for @payModeNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'MTN MoMo or Orange Money number'**
  String get payModeNumberLabel;

  /// No description provided for @payModeNumberHelp.
  ///
  /// In en, this message translates to:
  /// **'Where Mambanda sends the money it collects for you'**
  String get payModeNumberHelp;

  /// No description provided for @payModeNumberKeep.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep this number'**
  String get payModeNumberKeep;

  /// No description provided for @payModeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name on the account (optional)'**
  String get payModeNameLabel;

  /// No description provided for @payModeNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the number Mambanda should pay'**
  String get payModeNumberRequired;

  /// No description provided for @payModeNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t an MTN or Orange mobile number'**
  String get payModeNumberInvalid;

  /// No description provided for @payModeSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get payModeSave;

  /// No description provided for @payModeSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment settings saved'**
  String get payModeSaved;

  /// No description provided for @payModeNudge.
  ///
  /// In en, this message translates to:
  /// **'Let Mambanda collect for you so buyers can pay at the door'**
  String get payModeNudge;

  /// No description provided for @sellerDeliveriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery orders'**
  String get sellerDeliveriesTitle;

  /// No description provided for @sellerDeliveriesHint.
  ///
  /// In en, this message translates to:
  /// **'Pickup codes and your money for each delivery'**
  String get sellerDeliveriesHint;

  /// No description provided for @sellerDeliveriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No deliveries from your shop yet. When a buyer books one, it appears here with its pickup code.'**
  String get sellerDeliveriesEmpty;

  /// No description provided for @sellerDeliveryDoorChip.
  ///
  /// In en, this message translates to:
  /// **'💵 Buyer pays at the door'**
  String get sellerDeliveryDoorChip;

  /// No description provided for @sellerDeliveryDirectChip.
  ///
  /// In en, this message translates to:
  /// **'🤝 Buyer pays you directly'**
  String get sellerDeliveryDirectChip;

  /// No description provided for @sellerDeliveryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Hand the item only to the rider who shows this code'**
  String get sellerDeliveryCodeLabel;

  /// No description provided for @sellerDeliveryItem.
  ///
  /// In en, this message translates to:
  /// **'Item price'**
  String get sellerDeliveryItem;

  /// No description provided for @sellerDeliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Mambanda fee'**
  String get sellerDeliveryFee;

  /// No description provided for @sellerDeliveryYouGet.
  ///
  /// In en, this message translates to:
  /// **'You receive'**
  String get sellerDeliveryYouGet;

  /// No description provided for @sellerDeliveryAfter.
  ///
  /// In en, this message translates to:
  /// **'Paid within 24 h of delivery'**
  String get sellerDeliveryAfter;

  /// No description provided for @sellerDeliveryDue.
  ///
  /// In en, this message translates to:
  /// **'Delivered: payment on its way'**
  String get sellerDeliveryDue;

  /// No description provided for @sellerDeliveryPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get sellerDeliveryPaid;

  /// No description provided for @sellerDeliveryCancelled.
  ///
  /// In en, this message translates to:
  /// **'Not delivered: nothing is owed'**
  String get sellerDeliveryCancelled;

  /// No description provided for @sellerDeliveryTo.
  ///
  /// In en, this message translates to:
  /// **'to {number}'**
  String sellerDeliveryTo(String number);

  /// No description provided for @sellerDeliveryNoCash.
  ///
  /// In en, this message translates to:
  /// **'Don\'t take money from the rider.'**
  String get sellerDeliveryNoCash;

  /// No description provided for @sellerDeliveryDirectNote.
  ///
  /// In en, this message translates to:
  /// **'The buyer pays you directly. Make sure you\'re paid before you hand it over.'**
  String get sellerDeliveryDirectNote;

  /// No description provided for @exampleFeed.
  ///
  /// In en, this message translates to:
  /// **'In the feed'**
  String get exampleFeed;

  /// No description provided for @exampleNoCover.
  ///
  /// In en, this message translates to:
  /// **'No cover photo yet'**
  String get exampleNoCover;

  /// No description provided for @subLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the plans'**
  String get subLoadError;

  /// No description provided for @subUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid plans are coming soon'**
  String get subUnavailableTitle;

  /// No description provided for @subUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'You can keep selling with up to {count} active listings for free.'**
  String subUnavailableBody(int count);

  /// No description provided for @subContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get subContinue;

  /// No description provided for @subContinueFree.
  ///
  /// In en, this message translates to:
  /// **'Continue with the free plan'**
  String get subContinueFree;

  /// No description provided for @subMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subMonthly;

  /// No description provided for @subYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get subYearly;

  /// No description provided for @subPricePerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / month'**
  String subPricePerMonth(String price);

  /// No description provided for @subPerYear.
  ///
  /// In en, this message translates to:
  /// **'{price} a year, paid once'**
  String subPerYear(String price);

  /// No description provided for @subListingsUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} active listings'**
  String subListingsUpTo(int count);

  /// No description provided for @subListingsUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited active listings'**
  String get subListingsUnlimited;

  /// No description provided for @subFreeAllowance.
  ///
  /// In en, this message translates to:
  /// **'Without a plan: up to {count} active listings. You have {active} now.'**
  String subFreeAllowance(int count, int active);

  /// No description provided for @subCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'{plan} until {date}'**
  String subCurrentPlan(String plan, String date);

  /// No description provided for @subCurrentHint.
  ///
  /// In en, this message translates to:
  /// **'Paying for the same plan adds time. Another plan replaces it from today.'**
  String get subCurrentHint;

  /// No description provided for @subPay.
  ///
  /// In en, this message translates to:
  /// **'Pay {price} with MTN MoMo'**
  String subPay(String price);

  /// No description provided for @subApproveBody.
  ///
  /// In en, this message translates to:
  /// **'Dial *126# or open the MTN MoMo prompt and enter your PIN. Your plan starts the moment the payment clears.'**
  String get subApproveBody;

  /// No description provided for @subPayOrange.
  ///
  /// In en, this message translates to:
  /// **'Pay {price} with Orange Money'**
  String subPayOrange(String price);

  /// No description provided for @subApproveBodyOrange.
  ///
  /// In en, this message translates to:
  /// **'Approve the Orange Money prompt on your phone with your PIN (or dial #150# and confirm the waiting payment). Your plan starts the moment the payment clears.'**
  String get subApproveBodyOrange;

  /// No description provided for @subLeave.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen: the plan starts either way, and you\'ll get a notification.'**
  String get subLeave;

  /// No description provided for @subDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'{plan} is on'**
  String subDoneTitle(String plan);

  /// No description provided for @subDoneUntil.
  ///
  /// In en, this message translates to:
  /// **'Runs until {date}.'**
  String subDoneUntil(String date);

  /// No description provided for @subInProgress.
  ///
  /// In en, this message translates to:
  /// **'A plan payment is already waiting for your approval on your phone.'**
  String get subInProgress;

  /// No description provided for @subUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'Paid plans are not available right now. Try again later.'**
  String get subUnavailableNow;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
