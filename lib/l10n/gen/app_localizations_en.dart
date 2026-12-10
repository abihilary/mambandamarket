// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageSystemSubtitle => 'Follow your device language';

  @override
  String get navHome => 'Home';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navPublish => 'Publish';

  @override
  String get navMessages => 'Messages';

  @override
  String get navAccount => 'Account';

  @override
  String get accountTitle => 'My account';

  @override
  String get emailNotConfirmed => 'Email not confirmed';

  @override
  String get emailNotConfirmedBody =>
      'Confirm your address to secure your account.';

  @override
  String get resend => 'Resend';

  @override
  String get confirmationEmailSent => 'Confirmation email sent.';

  @override
  String planLabel(Object plan) {
    return 'Plan: $plan';
  }

  @override
  String get freePlan => 'Free plan';

  @override
  String listingsUnlimited(int count) {
    return '$count active · unlimited listings';
  }

  @override
  String listingsUsed(int count, int limit) {
    return '$count of $limit listings used';
  }

  @override
  String get sellerProgress => 'Seller progress';

  @override
  String get listingsPublished => 'Listings published';

  @override
  String get statTotalEarnings => 'Total earnings';

  @override
  String get statActiveListings => 'Active listings';

  @override
  String get statMessages => 'Messages';

  @override
  String get changePlan => 'Change plan';

  @override
  String get businessDashboard => 'Business dashboard';

  @override
  String get sellerSpace => 'Seller area';

  @override
  String get sellerSpaceSubtitle => 'What you have posted, and what it earned';

  @override
  String get changePassword => 'Change password';

  @override
  String get settingsPrivacy => 'Settings & privacy';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutConfirmTitle => 'Log out?';

  @override
  String get logOutConfirmBody =>
      'You\'ll need to sign in again to publish, buy or message anyone.';

  @override
  String get logOutConfirmCancel => 'Stay signed in';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get welcomeTitle => 'Your Market.';

  @override
  String get welcomeSubtitle => 'Everything you need, right in your community.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get createAccount => 'Create Account';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get logIn => 'Log In';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to manage your listings and messages';

  @override
  String get emailLabel => 'Email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get forgotPasswordQuestion => 'Forgot password?';

  @override
  String get signIn => 'Sign in';

  @override
  String get orDivider => 'OR';

  @override
  String get noAccountYet => 'No account yet?';

  @override
  String get signUpLink => 'Create an account';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get passwordMin6 => 'At least 6 characters';

  @override
  String get signInFailed => 'Sign-in failed. Please try again.';

  @override
  String get googleSignInFailed => 'Could not start Google sign-in.';

  @override
  String get signUpTitle => 'Create an account';

  @override
  String get joinMambanda => 'Join Mambanda Market';

  @override
  String get fullName => 'Full name';

  @override
  String get enterName => 'Enter your name';

  @override
  String get passwordMin8 => 'At least 8 characters';

  @override
  String get confirmEmailTitle => 'Confirm your email';

  @override
  String confirmEmailBody(Object email) {
    return 'We sent a confirmation link to $email. Open it, then log in to finish setting up your account.';
  }

  @override
  String get resendEmail => 'Resend email';

  @override
  String get sending => 'Sending…';

  @override
  String get goToLogin => 'Go to login';

  @override
  String get signUpRateLimited =>
      'Too many sign-up emails right now. Please try again in a while.';

  @override
  String get signUpFailed => 'Could not create the account. Please try again.';

  @override
  String get confirmationResent => 'Confirmation email resent.';

  @override
  String get resendRateLimited =>
      'Please wait a moment before requesting another email.';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get forgotPasswordHeading => 'Forgot password?';

  @override
  String get forgotPasswordBody =>
      'Enter your email address and we will send you a link to set a new one.';

  @override
  String get sendLink => 'Send link';

  @override
  String get checkEmailTitle => 'Check your email';

  @override
  String checkEmailBody(Object email) {
    return 'If an account exists for $email, we sent a link to reset your password. The link expires after a short while.';
  }

  @override
  String get backToLogin => 'Back to login';

  @override
  String get useAnotherEmail => 'Use another address';

  @override
  String get sendFailed => 'Could not send. Please try again.';

  @override
  String get tooManyAttempts =>
      'Too many attempts right now. Please try again shortly.';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get chooseNewPassword => 'Choose a new password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get updateButton => 'Update';

  @override
  String get passwordUpdated => 'Password updated.';

  @override
  String get updateFailed => 'Update failed.';

  @override
  String get resetLinkExpired =>
      'That reset link has expired. Request a new one.';

  @override
  String searchHintRegion(Object location) {
    return 'Search in $location';
  }

  @override
  String get forYou => 'For you';

  @override
  String galleryTitle(Object category) {
    return 'Gallery ($category)';
  }

  @override
  String get recommendedForYou => 'Recommended for you';

  @override
  String get wholeRegion => 'your area';

  @override
  String regionWithRadius(Object city, int radius) {
    return '$city (+$radius km)';
  }

  @override
  String nothingFoundFor(Object query) {
    return 'Nothing found for \"$query\"';
  }

  @override
  String noListingsIn(Object category) {
    return 'No listings in \"$category\"';
  }

  @override
  String get retry => 'Try again';

  @override
  String get connectionError =>
      'Couldn\'t reach the marketplace. Check your connection.';

  @override
  String get offlineChangeNotSaved =>
      'You\'re offline, so nothing was changed. Try again when you\'re connected.';

  @override
  String get savedCopyNote =>
      'You\'re offline. Showing what\'s saved on this device.';

  @override
  String get savedCopyServerNote =>
      'Couldn\'t refresh right now. Showing what\'s saved on this device.';

  @override
  String get savedCopyActionsOff =>
      'Connect to the internet to pay, confirm or cancel.';

  @override
  String get listingGone => 'This listing is no longer available.';

  @override
  String get errorTimeout =>
      'The marketplace is taking too long to answer. Please try again.';

  @override
  String get errorServer =>
      'The marketplace is having trouble right now. Please try again in a moment.';

  @override
  String get errorBadResponse =>
      'We got an unexpected reply. If you\'re on public Wi-Fi, you may need to sign in to it first.';

  @override
  String get errorUnexpected =>
      'Something went wrong loading this. Please try again.';

  @override
  String errorReference(String ref) {
    return 'Ref: $ref';
  }

  @override
  String get favoriteSignInRequired => 'Sign in to save listings.';

  @override
  String get favoriteUpdateFailed => 'Couldn\'t update your favorites.';

  @override
  String get favoritesTitle => 'My favorites';

  @override
  String get signInToSeeFavorites => 'Sign in to see your favorites.';

  @override
  String get noFavoritesYet => 'No favorites yet.';

  @override
  String get favoritesOtherCategory => 'Other';

  @override
  String get messagesTitle => 'Messages & Chats';

  @override
  String get noChatsYet => 'No active chats yet.';

  @override
  String get signInToSeeMessages => 'Sign in to see your messages.';

  @override
  String get couldNotLoadMessages => 'Could not load your messages.';

  @override
  String get messagesSearchHint => 'Search messages';

  @override
  String get messagesFilterAll => 'All';

  @override
  String get messagesFilterUnread => 'Unread';

  @override
  String get messagesNoUnread => 'Nothing unread.';

  @override
  String get messagesNoMatches => 'No conversation matches your search.';

  @override
  String get chatUnknownUser => 'User';

  @override
  String get chatUnknownListing => 'Listing';

  @override
  String get timeJustNow => 'now';

  @override
  String timeMinutesShort(Object count) {
    return '${count}m';
  }

  @override
  String timeHoursShort(Object count) {
    return '${count}h';
  }

  @override
  String timeDaysShort(Object count) {
    return '${count}d';
  }

  @override
  String get bizDashTitle => 'Store Dashboard';

  @override
  String get bizDashGoToHomeFeed => 'Go to Home Feed';

  @override
  String get bizDashAddNewItem => 'Add New Item';

  @override
  String get bizDashPerformanceOverview => 'Performance Overview';

  @override
  String bizDashActiveListings(Object count) {
    return 'Active Listings ($count)';
  }

  @override
  String get bizDashFilterAll => 'All';

  @override
  String get bizDashFilterInStock => 'In Stock';

  @override
  String get bizDashFilterOutOfStock => 'Out of Stock';

  @override
  String get bizDashTryAgain => 'Try again';

  @override
  String get bizDashSignInPrompt => 'Sign in to manage your store.';

  @override
  String get bizDashLoadError =>
      'Could not load your inventory. Check your connection.';

  @override
  String get bizDashNoItems => 'No items in your inventory yet.';

  @override
  String bizDashNoMatch(Object filter) {
    return 'Nothing matches \"$filter\".';
  }

  @override
  String get bizDashYourStore => 'Your store';

  @override
  String get bizDashSetupStorefront => 'Set up your storefront';

  @override
  String get bizDashVerifiedMerchant => 'Verified Merchant • ';

  @override
  String bizDashReviewsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '$count review',
    );
    return '$_temp0';
  }

  @override
  String get bizDashGoToHomeMarketplace => 'Go to Home Marketplace';

  @override
  String get bizDashEditStore => 'Edit Store';

  @override
  String get bizDashTotalRevenue => 'Total Revenue';

  @override
  String get bizDashItemsSold => 'Items Sold';

  @override
  String bizDashUnitsCount(Object count) {
    return '$count Units';
  }

  @override
  String get bizDashStoreVisits => 'Store Visits';

  @override
  String get bizDashInquiries => 'Inquiries';

  @override
  String bizDashImagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images',
      one: '1 image',
    );
    return '$_temp0';
  }

  @override
  String get bizDashGeneralCategory => 'General';

  @override
  String bizDashQty(Object count) {
    return '• Qty: $count';
  }

  @override
  String get bizDashGuarantee => 'Guarantee';

  @override
  String get bizDashEditItem => 'Edit Item';

  @override
  String get bizDashDeleteItem => 'Delete Item';

  @override
  String get bizDashDeleteTitle => 'Delete Listing';

  @override
  String bizDashDeleteConfirm(Object title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get bizDashCancel => 'Cancel';

  @override
  String get bizDashDelete => 'Delete';

  @override
  String get bizDashListingCreated => 'Listing created successfully!';

  @override
  String get bizDashItemUpdated => 'Item updated successfully!';

  @override
  String get bizDashItemDeleted => 'Item deleted successfully';

  @override
  String get chatDefaultUser => 'User';

  @override
  String get chatDefaultListing => 'Listing';

  @override
  String get chatLoadError => 'Could not load this conversation.';

  @override
  String get chatTryAgain => 'Try again';

  @override
  String get chatEmpty => 'Say hello to start the conversation.';

  @override
  String get chatInputHint => 'Write a message…';

  @override
  String get chatAttach => 'Attach';

  @override
  String get chatShipAction => 'Ship';

  @override
  String get chatShipPrompt => 'Ship this to me';

  @override
  String get chatShipPromptGeneric => 'Ask us to ship something';

  @override
  String get chatShipDismiss => 'Not now';

  @override
  String get chatAttachPhoto => 'Photo library';

  @override
  String get chatAttachCamera => 'Take a photo';

  @override
  String get chatAttachDocument => 'Document';

  @override
  String get chatAttachCancel => 'Cancel';

  @override
  String get chatSendFailed => 'Not sent. Tap to retry.';

  @override
  String get chatUploadFailed => 'Could not send that file.';

  @override
  String chatFileTooLarge(int limit) {
    return 'Files must be under $limit MB.';
  }

  @override
  String get chatOpenFailed => 'Could not open this file.';

  @override
  String get chatAttachmentLabel => 'Attachment';

  @override
  String get createEditItem => 'Edit Item';

  @override
  String get createAddNewItem => 'Add New Item';

  @override
  String get createProductImages => 'Product Images';

  @override
  String get createAddMedia => 'Add Media';

  @override
  String get createTakePhotoWithCamera => 'Take Photo with Camera';

  @override
  String get createChooseFromGallery => 'Choose from Gallery';

  @override
  String get createSelectCategory => 'Select Category';

  @override
  String get createLoading => 'Loading…';

  @override
  String get createPleaseChooseCategory => 'Please choose a category';

  @override
  String get createPleaseChooseACategory => 'Please choose a category.';

  @override
  String get categoryPickerTitle => 'Choose a category';

  @override
  String get categoryPickerSearch => 'Search categories';

  @override
  String categoryPickerAllIn(Object name) {
    return 'Everything in $name';
  }

  @override
  String categoryPickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategories',
      one: '1 subcategory',
    );
    return '$_temp0';
  }

  @override
  String get categoryPickerNoMatch => 'No category matches that.';

  @override
  String get createListingLocation => 'Location';

  @override
  String get createListingLocationHint => 'e.g. Akwa, Douala';

  @override
  String get createListingLocationHelp =>
      'Where buyers can meet you or collect the item.';

  @override
  String get createListingLocationTooLong =>
      'Location is too long (120 characters max).';

  @override
  String get createListingTitle => 'Listing Title';

  @override
  String get createPleaseEnterTitle => 'Please enter a title';

  @override
  String get createDescription => 'Description';

  @override
  String get createDescriptionHint =>
      'What it is, what condition it is in, what is included.';

  @override
  String get createDescriptionOptional =>
      'Optional, but items with a description sell faster.';

  @override
  String get createPriceLabel => 'Price (FCFA)';

  @override
  String get createEnterPrice => 'Enter price';

  @override
  String get createInvalidPrice => 'Invalid price';

  @override
  String get createQuantity => 'Quantity';

  @override
  String get createEnterQuantity => 'Enter quantity';

  @override
  String get createMinQuantity => 'Min 1';

  @override
  String get createCondition => 'Condition';

  @override
  String get createConditionNew => 'New';

  @override
  String get createConditionLikeNew => 'Like New';

  @override
  String get createConditionUsed => 'Used';

  @override
  String get createConditionRefurbished => 'Refurbished';

  @override
  String get createIncludesGuarantee => 'Includes Guarantee / Warranty';

  @override
  String get createSaveChanges => 'Save Changes';

  @override
  String get createPublishItem => 'Publish Item';

  @override
  String get createListingLimitReached => 'Listing limit reached';

  @override
  String get createNotNow => 'Not now';

  @override
  String get createUpgradePlan => 'Upgrade plan';

  @override
  String get createSelectAtLeastOneImage => 'Please select at least one image.';

  @override
  String get createListingPublished => 'Listing published.';

  @override
  String get createListingUpdated => 'Changes saved.';

  @override
  String get createCouldNotSaveChanges =>
      'Could not save your changes. Check your connection.';

  @override
  String get createCouldNotLoadImages =>
      'Could not load this item\'s photos, so they cannot be changed here.';

  @override
  String get createSignInToPublish => 'Please sign in to publish a listing.';

  @override
  String get createCouldNotPublish =>
      'Could not publish. Check your connection.';

  @override
  String get createCouldNotLoadCategories => 'Could not load categories.';

  @override
  String createFailedToCapturePhoto(Object error) {
    return 'Failed to capture photo: $error';
  }

  @override
  String createFailedToPickImages(Object error) {
    return 'Failed to pick images: $error';
  }

  @override
  String get detailSignInToSave => 'Sign in to save items.';

  @override
  String get detailSignInToMessage => 'Sign in to message the seller.';

  @override
  String get referralTitle => 'Referral code';

  @override
  String get referralSkip => 'Skip';

  @override
  String get referralSkipForNow => 'Skip for now';

  @override
  String get detailSoldBy => 'Sold by';

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get avatarFromGallery => 'Choose from gallery';

  @override
  String get avatarFromCamera => 'Take a photo';

  @override
  String get avatarCancel => 'Cancel';

  @override
  String get avatarUploadFailed =>
      'Couldn\'t update your picture. Please try again.';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get editProfileSave => 'Save changes';

  @override
  String get editProfileSaved => 'Profile updated.';

  @override
  String get editProfileFailed =>
      'Couldn\'t save your profile. Please try again.';

  @override
  String get editProfilePhone => 'Phone number';

  @override
  String get editProfilePhoneHelper =>
      'Shown only to businesses you order from.';

  @override
  String get editProfileCity => 'City';

  @override
  String get editProfileBio => 'About you';

  @override
  String get accountEditProfile => 'Edit profile';

  @override
  String get profileFallbackName => 'Profile';

  @override
  String get profileLoadFailed => 'Couldn\'t load this profile.';

  @override
  String get profileRetry => 'Try again';

  @override
  String get profileRoleBuyer => 'Buyer';

  @override
  String get profileRoleSeller => 'Seller';

  @override
  String get profileRoleCompany => 'Business';

  @override
  String profileRatingCount(int count) {
    return '($count reviews)';
  }

  @override
  String profileShopTitle(int count) {
    return 'Shop ($count)';
  }

  @override
  String get profileShopEmpty => 'Nothing listed right now.';

  @override
  String get profileViewSeller => 'View seller';

  @override
  String get referralContinue => 'Continue';

  @override
  String get referralBodyLater =>
      'Enter the code of the friend who invited you. It can only be used once.';

  @override
  String get inviteEnterFriendsCode => 'Invited by a friend? Enter their code';

  @override
  String get inviteFriendsCodeSaved => 'Thanks! Your friend has been credited.';

  @override
  String get referralHeading => 'Have a referral code?';

  @override
  String get referralBody =>
      'If a friend invited you, enter their code below. You can skip this and add it later from Invite friends.';

  @override
  String get referralCodeOptional => 'Referral code (optional)';

  @override
  String get referralCodeHint => 'Enter code';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String get inviteTitle => 'Invite friends';

  @override
  String get inviteYourCode => 'Your code';

  @override
  String get inviteExplainer =>
      'Share your link. When a friend signs up with it, the referral counts straight away.';

  @override
  String get inviteCopy => 'Copy';

  @override
  String get inviteCopied => 'Code copied.';

  @override
  String get inviteShare => 'Share';

  @override
  String inviteShareText(String code, String link) {
    return 'Join me on Mambanda Market. My code $code is already in this link: $link';
  }

  @override
  String get inviteInvited => 'Invited';

  @override
  String get inviteQualified => 'Joined';

  @override
  String get inviteRewarded => 'Paid';

  @override
  String get inviteNoneYet => 'No invites yet.';

  @override
  String get inviteLoadError => 'Could not load your referrals.';

  @override
  String referralInvitedBy(String name) {
    return 'Invited by $name';
  }

  @override
  String get inviteReferredBy => 'You joined with a friend’s code.';

  @override
  String inviteMilestone(Object amount, Object count) {
    return 'Bonus: $amount when you reach $count referrals.';
  }

  @override
  String inviteCommission(Object percent) {
    return 'Plus $percent% of every subscription payment your friends make.';
  }

  @override
  String inviteCommissionMonths(Object percent, Object months) {
    return 'Plus $percent% of your friends\' subscription payments for their first $months months.';
  }

  @override
  String get inviteEarnedTotal => 'Earned';

  @override
  String get inviteHistory => 'Your referrals';

  @override
  String inviteJoinedOn(Object date) {
    return 'Joined $date';
  }

  @override
  String get inviteSomeone => 'A friend';

  @override
  String get inviteUnpaid => 'Not paid yet';

  @override
  String get safetyNoticeTitle => 'Safety & Payment Notice';

  @override
  String get safetyNoticeIntro =>
      'Please keep your transaction safe by adhering to the following rules:';

  @override
  String get safetyOnSiteTitle => 'On-Site Transaction';

  @override
  String get safetyOnSiteBody =>
      'Payment and item inspection should be completed on-site during delivery.';

  @override
  String get safetySecureLocationTitle => 'Meet in Secure Locations';

  @override
  String get safetySecureLocationBody =>
      'Always arrange meetings in well-lit, public, and secure locations.';

  @override
  String get safetyDisclaimerTitle => 'Platform Disclaimer';

  @override
  String get safetyDisclaimerBody =>
      'The platform is not liable for advance payments or agreements made independently between parties.';

  @override
  String get safetyDontShowAgain => 'Don\'t show this again';

  @override
  String get safetyCancel => 'Cancel';

  @override
  String get safetyProceedToChat => 'Proceed to Chat';

  @override
  String get detailOwnListing => 'This is your own listing.';

  @override
  String get detailConditionFallback => 'Local pickup only';

  @override
  String detailViews(Object count) {
    return '$count views';
  }

  @override
  String get detailDetails => 'Details';

  @override
  String get detailNoDescription => 'No description provided.';

  @override
  String get detailRelated => 'Similar listings';

  @override
  String get detailMessageSeller => 'Message';

  @override
  String detailPostedMinutes(Object count) {
    return '$count min ago';
  }

  @override
  String detailPostedHours(Object count) {
    return '$count h ago';
  }

  @override
  String detailPostedDays(Object count) {
    return '$count d ago';
  }

  @override
  String get onbBizTitle => 'Store Profile Setup';

  @override
  String get onbBizTakePhoto => 'Take Photo with Camera';

  @override
  String get onbBizChooseFromGallery => 'Choose from Gallery';

  @override
  String get onbBizSelectBanner => 'Select Store Banner';

  @override
  String get onbBizSelectLogo => 'Select Store Logo';

  @override
  String onbBizBannerPickFailed(Object error) {
    return 'Failed to select banner image: $error';
  }

  @override
  String onbBizAvatarPickFailed(Object error) {
    return 'Failed to select avatar image: $error';
  }

  @override
  String get onbBizUploadBanner => 'Upload Store Banner';

  @override
  String get onbBizChangeBanner => 'Change Banner';

  @override
  String get onbBizShopNameLabel => 'Shop Name*';

  @override
  String get onbBizShopNameRequired => 'Shop name required';

  @override
  String get onbBizShopLocationLabel => 'Shop Location*';

  @override
  String get onbBizShopLocationRequired => 'Shop location required';

  @override
  String get onbBizShopDescriptionLabel => 'Shop Description*';

  @override
  String get onbBizShopDescriptionHint =>
      'Tell customers about your products and services...';

  @override
  String get onbBizDescriptionRequired => 'Description required';

  @override
  String get onbBizSupportPhoneLabel => 'Business Support Phone*';

  @override
  String get onbBizPhoneRequired => 'Phone required';

  @override
  String get onbBizSaved => 'Storefront saved.';

  @override
  String get onbBizSaveFailed =>
      'Could not save your storefront. Please try again.';

  @override
  String get onbBizSaveContinue => 'Save & Continue to Dashboard';

  @override
  String get onbIndChooseFromGallery => 'Choose from Gallery';

  @override
  String get onbIndTakePhoto => 'Take a Photo';

  @override
  String get onbIndRemovePhoto => 'Remove Photo';

  @override
  String onbIndImagePickFailed(Object error) {
    return 'Failed to pick image: $error';
  }

  @override
  String onbIndSubmissionFailed(Object error) {
    return 'Submission failed: $error';
  }

  @override
  String get onbIndAppBarTitle => 'Setup Seller Profile';

  @override
  String get onbIndHeaderTitle => 'Become an Individual Seller';

  @override
  String get onbIndHeaderSubtitle =>
      'Set up your personal seller profile to start listing pre-loved items and connecting with local buyers.';

  @override
  String get onbIndNameLabel => 'Full Name / Display Name *';

  @override
  String get onbIndNameHint => 'e.g., Jane Doe';

  @override
  String get onbIndNameRequired => 'Please enter your name';

  @override
  String get onbIndNameTooShort => 'Name must be at least 2 characters';

  @override
  String get onbIndPhoneLabel => 'Phone Number *';

  @override
  String get onbIndPhoneHint => '+1 234 567 8900';

  @override
  String get onbIndPhoneHelper => 'For buyer communication and verification';

  @override
  String get onbIndPhoneRequired => 'Please enter your phone number';

  @override
  String get onbIndPhoneInvalid => 'Please enter a valid phone number';

  @override
  String get onbIndBioLabel => 'Short Bio (Optional)';

  @override
  String get onbIndBioHint =>
      'Tell buyers a bit about what you sell (e.g., \"Clearing out tech gadgets & outdoor gear in good condition!\")';

  @override
  String get onbIndInfoBanner =>
      'Individual seller accounts are meant for private, non-commercial sales. You can upgrade to a business tier anytime later.';

  @override
  String get onbIndSubmitButton => 'Complete Profile & Open Hub';

  @override
  String get roleUpdateError => 'Could not update your account type.';

  @override
  String get roleAppBarTitle => 'Choose Account Type';

  @override
  String get roleHeading => 'How will you use the platform?';

  @override
  String get roleSubheading =>
      'You can update your tier or subscribe anytime later in settings.';

  @override
  String get roleBuyerTitle => 'Buyer (Individual)';

  @override
  String get roleBuyerSubtitle =>
      'Browse items, chat with sellers, save favorites.';

  @override
  String get roleBadgeFree => 'FREE';

  @override
  String get roleBuyerSellerTitle => 'Buyer + Seller (Individual)';

  @override
  String get roleBuyerSellerSubtitle =>
      'Post & manage items in your personal seller dashboard.';

  @override
  String get roleBadgeSubscription => 'SUBSCRIPTION';

  @override
  String get roleBusinessTitle => 'Business Store';

  @override
  String get roleBusinessSubtitle =>
      'Branded storefront, custom banner/logo & store features.';

  @override
  String get roleBadgeBusiness => 'BUSINESS TIER';

  @override
  String get roleContinueFree => 'Get Started (Free)';

  @override
  String get roleContinuePaid => 'Continue to Subscription Plan';

  @override
  String get sellerDashTitle => 'My Seller Hub';

  @override
  String get sellerDashHomeTooltip => 'Go to Home Feed';

  @override
  String get sellerDashSellItem => 'Sell Item';

  @override
  String get sellerDashActiveItems => 'Active Items';

  @override
  String get sellerDashTotalEarned => 'Total Earned';

  @override
  String get sellerDashTotalViews => 'Total Views';

  @override
  String get sellerDashInquiries => 'Inquiries';

  @override
  String sellerDashActiveTab(Object count) {
    return 'Active Listings ($count)';
  }

  @override
  String sellerDashSoldTab(Object count) {
    return 'Sold ($count)';
  }

  @override
  String get sellerDashAccountName => 'Personal Seller Account';

  @override
  String get sellerDashAccountTier => 'Individual Tier • Member since 2026';

  @override
  String get sellerDashIndividualBadge => 'INDIVIDUAL';

  @override
  String get sellerDashBusinessBadge => 'BUSINESS';

  @override
  String get sellerDashCompanyBadge => 'COMPANY';

  @override
  String get sellerDashViewProfile => 'View profile';

  @override
  String get homeNearMe => 'Near me';

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get searchClearRecents => 'Clear';

  @override
  String get searchEmptyPrompt => 'Search for anything on Mambanda Market.';

  @override
  String searchNoResults(Object query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get searchNoResultsFiltered => 'Nothing matches these filters.';

  @override
  String searchResultsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get filterCategory => 'Category';

  @override
  String get filterPrice => 'Price';

  @override
  String get filterCondition => 'Condition';

  @override
  String get filterSort => 'Sort';

  @override
  String get filterReset => 'Reset all';

  @override
  String get filterApply => 'Apply';

  @override
  String get filterAny => 'Any';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortPriceLow => 'Price: low to high';

  @override
  String get sortPriceHigh => 'Price: high to low';

  @override
  String get sortNearest => 'Nearest first';

  @override
  String get priceMin => 'Min';

  @override
  String get priceMax => 'Max';

  @override
  String get locationDenied =>
      'Location is off for Mambanda, so we cannot tell you how far away things are.';

  @override
  String get locationDeniedForever =>
      'Location is blocked for Mambanda. You can turn it back on in your phone\'s Settings.';

  @override
  String get locationServicesOff =>
      'Turn on location on your phone to see what is near you.';

  @override
  String get locationUnavailable =>
      'Could not work out where you are. Try again in a moment.';

  @override
  String get createUseMyLocation => 'Use my current location';

  @override
  String get createLocationCaptured =>
      'Buyers will see roughly how far away this is.';

  @override
  String get createLocationRemove => 'Remove';

  @override
  String hubBackfillBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of your listings do not show buyers how far away they are',
      one: '1 of your listings does not show buyers how far away it is',
    );
    return '$_temp0';
  }

  @override
  String get hubBackfillAction => 'Add my location';

  @override
  String get hubBackfillDismiss => 'Not now';

  @override
  String get hubBackfillConfirmTitle => 'Add your location to these listings?';

  @override
  String hubBackfillConfirmBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your approximate position is added to $count listings.',
      one: 'Your approximate position is added to 1 listing.',
    );
    return '$_temp0 Buyers see a distance, never an address, and you can remove it from any listing by editing it.';
  }

  @override
  String get hubBackfillConfirm => 'Add it';

  @override
  String hubBackfillDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added to $count listings.',
      one: 'Added to 1 listing.',
    );
    return '$_temp0';
  }

  @override
  String get hubBackfillFailed =>
      'Could not update every listing. Try again later.';

  @override
  String get sellerDashStatActive => 'Active';

  @override
  String get sellerDashStatSold => 'Sold';

  @override
  String get sellerDashStatViews => 'Views';

  @override
  String get sellerDashStatInquiries => 'Inquiries';

  @override
  String get sellerDashItemUpdated => 'Listing updated.';

  @override
  String get sellerDashListingsUnlimited => 'Unlimited listings';

  @override
  String sellerDashListingsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings left',
      one: '1 listing left',
      zero: 'No listings left this month',
    );
    return '$_temp0';
  }

  @override
  String get sellerDashGoToMarketplace => 'Go to Home Marketplace';

  @override
  String get sellerDashTryAgain => 'Try again';

  @override
  String get sellerDashNoActiveItems => 'No active items listed yet.';

  @override
  String sellerDashImgsCount(Object count) {
    return '$count imgs';
  }

  @override
  String sellerDashViewsCount(Object count) {
    return '$count views';
  }

  @override
  String sellerDashChatsCount(Object count) {
    return '$count chats';
  }

  @override
  String get sellerDashMarkAsSold => 'Mark as Sold';

  @override
  String get sellerDashEdit => 'Edit';

  @override
  String get sellerDashDelete => 'Delete';

  @override
  String get sellerDashNoSoldItems => 'No sold items yet.';

  @override
  String sellerDashSoldTo(Object buyer, Object date) {
    return 'Sold to $buyer on $date';
  }

  @override
  String get sellerDashDeleteTitle => 'Delete Listing?';

  @override
  String sellerDashDeleteConfirm(Object title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get sellerDashCancel => 'Cancel';

  @override
  String get sellerDashListingDeleted => 'Listing deleted.';

  @override
  String get sellerDashListedSuccess => 'Item listed for sale successfully!';

  @override
  String sellerDashMarkedSold(Object title) {
    return '\"$title\" marked as sold!';
  }

  @override
  String get sellerDashSignInPrompt => 'Sign in to view your seller hub.';

  @override
  String get sellerDashLoadError =>
      'Could not load your listings. Check your connection.';

  @override
  String get subSelectPlan => 'Select Plan';

  @override
  String get subBusinessStorePlans => 'Business Store Plans';

  @override
  String get subSellerSubscriptions => 'Seller Subscriptions';

  @override
  String get subChoosePlanSubtitle =>
      'Choose the plan that fits your growth goals.';

  @override
  String get subBillingMonthly => 'Monthly';

  @override
  String get subBillingYearly => 'Yearly (Save 20%)';

  @override
  String get subTermsOfUse => 'Terms of Use';

  @override
  String get subPrivacyPolicy => 'Privacy Policy';

  @override
  String get subRestorePurchases => 'Restore Purchases';

  @override
  String subSubscribeTo(Object name) {
    return 'Subscribe to $name';
  }

  @override
  String get subPerMonth => '/ month';

  @override
  String get subBilledAnnually => 'Billed annually';

  @override
  String get subPlanClassic => 'Classic';

  @override
  String get subPlanProBusiness => 'Pro Business';

  @override
  String get subPlanVipEnterprise => 'VIP Enterprise';

  @override
  String get subPlanProSeller => 'Pro Seller';

  @override
  String get subPlanVipSeller => 'VIP Seller';

  @override
  String get subBadgeMostPopular => 'MOST POPULAR';

  @override
  String get subBadgeExclusive => 'EXCLUSIVE';

  @override
  String get subBadgeBestValue => 'BEST VALUE';

  @override
  String get subBadgeTopSeller => 'TOP SELLER';

  @override
  String get subFeatBasicStorefront => 'Basic Storefront Page';

  @override
  String get subFeatUpTo25Listings => 'Up to 25 Active Listings';

  @override
  String get subFeatStandardSearchRanking => 'Standard Search Ranking';

  @override
  String get subFeatBasicCustomerAnalytics => 'Basic Customer Analytics';

  @override
  String get subFeatCustomBrandedStorefront =>
      'Fully Custom Branded Storefront';

  @override
  String get subFeatUnlimitedActiveListings => 'Unlimited Active Listings';

  @override
  String get subFeatPrioritySearchRanking => 'Priority Search Ranking';

  @override
  String get subFeatCustomLogoBanner => 'Custom Logo & Shop Banner';

  @override
  String get subFeatAdvancedSalesAnalytics => 'Advanced Sales Analytics';

  @override
  String get subFeatAllProFeatures => 'All Pro Features Included';

  @override
  String get subFeatTopTierHomepage => 'Top Tier Homepage Placement';

  @override
  String get subFeatDedicatedAccountManager => 'Dedicated Account Manager';

  @override
  String get subFeatZeroTransactionFees => 'Zero Marketplace Transaction Fees';

  @override
  String get subFeatVerifiedBusinessBadge => 'Verified Business Badge';

  @override
  String get subFeatPostUpTo5Items => 'Post Up to 5 Items';

  @override
  String get subFeatPersonalSellerDashboard => 'Personal Seller Dashboard';

  @override
  String get subFeatStandardSupport => 'Standard Support';

  @override
  String get subFeatUnlimitedItemListings => 'Unlimited Item Listings';

  @override
  String get subFeatDirectBuyerMessaging => 'Direct Buyer Messaging';

  @override
  String get subFeatFeaturedListingBadges => 'Featured Listing Badges';

  @override
  String get subFeatTopPlacementSearch => 'Top Placement in Search Results';

  @override
  String get subFeatInstantPushNotifications =>
      'Instant Push Notifications to Buyers';

  @override
  String get subFeat247PrioritySupport => '24/7 Priority Support';

  @override
  String get sellerDashSoldItemFallback => 'Sold item';

  @override
  String get sellerDashBuyerFallback => 'Buyer';

  @override
  String get sellerDashGeneralCategory => 'General';

  @override
  String get blockedTitle => 'Account blocked';

  @override
  String get blockedBodyDefault =>
      'Your account has been blocked and can no longer be used on Mambanda Market.';

  @override
  String get suspendedTitle => 'Account suspended';

  @override
  String get suspendedBodyDefault =>
      'Your account has been temporarily suspended.';

  @override
  String suspendedUntil(Object date) {
    return 'Suspension ends on $date';
  }

  @override
  String get suspendedIndefinite => 'This suspension has no set end date.';

  @override
  String get moderationContactSupport =>
      'If you believe this is a mistake, please contact support.';

  @override
  String get moderationCheckAgain => 'Check again';

  @override
  String get moderationSignOut => 'Sign out';

  @override
  String get moderationStillRestricted => 'Your account is still restricted.';

  @override
  String get reportListing => 'Report listing';

  @override
  String get reportSeller => 'Report seller';

  @override
  String get reportReasonLabel => 'Reason';

  @override
  String get reportReasonSpam => 'Spam or scam';

  @override
  String get reportReasonProhibited => 'Prohibited or illegal item';

  @override
  String get reportReasonOffensive => 'Offensive or inappropriate';

  @override
  String get reportReasonCounterfeit => 'Counterfeit or misleading';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportDetailsLabel => 'Details (optional)';

  @override
  String get reportDetailsHint => 'Add anything that helps us review this.';

  @override
  String get reportSubmit => 'Submit report';

  @override
  String get reportSuccess => 'Thanks — your report has been sent.';

  @override
  String get reportError => 'Couldn\'t send the report. Please try again.';

  @override
  String get reportSignInRequired => 'Sign in to report.';

  @override
  String get reportSelectReason => 'Please choose a reason.';

  @override
  String get orderStatusPendingPayment => 'Awaiting payment';

  @override
  String get orderStatusPaid => 'Paid';

  @override
  String get orderStatusFulfilled => 'Sent';

  @override
  String get orderStatusCompleted => 'Completed';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get orderStatusRefunded => 'Refunded';

  @override
  String get payoutStatusPending => 'Pending';

  @override
  String get payoutStatusProcessing => 'Processing';

  @override
  String get payoutStatusPaid => 'Paid';

  @override
  String get payoutStatusFailed => 'Failed';

  @override
  String get payoutStatusCancelled => 'Cancelled';

  @override
  String get detailBuyNow => 'Buy now';

  @override
  String get detailVerifiedCompany => 'Verified company';

  @override
  String get detailBuyerProtected =>
      'Protected purchase — we hold your payment until you confirm delivery.';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get checkoutQuantity => 'Quantity';

  @override
  String get checkoutEscrowTitle => 'Your money is protected';

  @override
  String get checkoutEscrowBody =>
      'We hold your payment safely. The seller is only paid once you confirm you received your order.';

  @override
  String get checkoutDeliveryTitle => 'Delivery details';

  @override
  String get checkoutNameLabel => 'Full name';

  @override
  String get checkoutNameRequired => 'Please enter the recipient\'s name';

  @override
  String get checkoutPhoneLabel => 'Phone number';

  @override
  String get checkoutPhoneRequired => 'Please enter a phone number';

  @override
  String get checkoutAddressLabel => 'Address';

  @override
  String get checkoutAddressRequired => 'Please enter a delivery address';

  @override
  String get checkoutCityLabel => 'City';

  @override
  String get checkoutCityRequired => 'Please enter a city';

  @override
  String get checkoutNoteLabel => 'Note for the seller (optional)';

  @override
  String get checkoutNoteHint => 'Landmark, delivery time, size…';

  @override
  String get checkoutSummaryTitle => 'Order summary';

  @override
  String checkoutUnitPrice(Object price, Object count) {
    return '$price × $count';
  }

  @override
  String get checkoutSubtotal => 'Subtotal';

  @override
  String get checkoutTotal => 'Total';

  @override
  String get checkoutPaymentTitle => 'Payment method';

  @override
  String get checkoutMethodMtn => 'MTN Mobile Money';

  @override
  String get checkoutMethodOrange => 'Orange Money';

  @override
  String get checkoutMomoLabel => 'Mobile Money number';

  @override
  String get checkoutMomoHelper =>
      'You\'ll get a prompt on this number to approve the payment.';

  @override
  String get checkoutMomoRequired => 'Please enter the number to charge';

  @override
  String get checkoutFixFields => 'Please complete the highlighted fields.';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSystem => 'System default';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String checkoutPayNow(Object amount) {
    return 'Pay $amount securely';
  }

  @override
  String get checkoutSignInRequired => 'Sign in to buy this item.';

  @override
  String get checkoutOrderFailed =>
      'Could not place your order. Please try again.';

  @override
  String get checkoutPaymentPending =>
      'Payment started. Approve the prompt on your phone to finish.';

  @override
  String get checkoutPaymentOpenFailed =>
      'Could not open the payment page. You can pay again from the order.';

  @override
  String get checkoutPaymentFailed =>
      'Order placed, but payment could not start. You can pay from the order.';

  @override
  String get myOrders => 'My orders';

  @override
  String get myOrdersSubtitle => 'Track and view your orders';

  @override
  String get inviteFriendsSubtitle => 'Earn rewards together';

  @override
  String get ordersTitle => 'My orders';

  @override
  String get ordersEmpty => 'You haven\'t bought anything yet.';

  @override
  String get ordersSignInRequired => 'Sign in to see your orders.';

  @override
  String get ordersLoadError =>
      'Could not load your orders. Check your connection.';

  @override
  String get ordersTryAgain => 'Try again';

  @override
  String get ordersLoadMore => 'Load more';

  @override
  String ordersItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String ordersPlacedOn(Object date) {
    return 'Placed on $date';
  }

  @override
  String get orderDetailTitle => 'Order';

  @override
  String get orderDetailLoadError => 'Could not load this order.';

  @override
  String get orderDetailItems => 'Items';

  @override
  String get orderDetailDelivery => 'Delivery';

  @override
  String get orderDetailNote => 'Your note';

  @override
  String get orderDetailSubtotal => 'Subtotal';

  @override
  String get orderDetailTotal => 'Total';

  @override
  String orderDetailQuantity(Object count) {
    return 'Qty $count';
  }

  @override
  String get orderEscrowPendingTitle => 'Payment not started';

  @override
  String get orderEscrowPendingBody =>
      'Nothing has been charged yet. Your money is only taken when you pay, and even then we hold it until you confirm delivery.';

  @override
  String get orderEscrowHeldTitle => 'We\'re holding your payment';

  @override
  String orderEscrowHeldBody(Object amount) {
    return '$amount is held safely by Mambanda Market. The seller cannot touch it until you confirm you received your order.';
  }

  @override
  String orderEscrowAutoRelease(Object date) {
    return 'If you don\'t confirm, the payment is released automatically on $date.';
  }

  @override
  String get orderEscrowReleasedTitle => 'Payment released';

  @override
  String get orderEscrowReleasedBody =>
      'You confirmed delivery, so the seller has been paid. Thank you.';

  @override
  String get orderPaidDirectTitle => 'Paid to the seller';

  @override
  String get orderPaidDirectBody =>
      'This shop is paid as soon as you pay, so there was nothing to hold and nothing for you to confirm.';

  @override
  String get orderEscrowRefundedTitle => 'Payment refunded';

  @override
  String get orderEscrowRefundedBody =>
      'Your payment has been returned to you.';

  @override
  String get shipmentCodeTitle => 'Your delivery code';

  @override
  String get shipmentCodeBody =>
      'Read this code to the driver when they hand your order over. Don\'t share it before then — it is how we know you actually received your parcel.';

  @override
  String get shipmentOnTheRoadTitle => 'On the way';

  @override
  String get shipmentOnTheRoadBody =>
      'A driver has your order and is on the way to you.';

  @override
  String get shipmentPreparingTitle => 'Being prepared';

  @override
  String get shipmentPreparingBody =>
      'The shop is packing your order for delivery.';

  @override
  String get shipmentDeliveredTitle => 'Delivered';

  @override
  String shipmentDeliveredBody(Object date) {
    return 'Handed over on $date.';
  }

  @override
  String get shipmentFailedTitle => 'Delivery problem';

  @override
  String get shipmentFailedBody =>
      'The driver couldn\'t complete this delivery. The shop will be in touch.';

  @override
  String get orderConfirmDelivery => 'Confirm delivery';

  @override
  String get orderConfirmTitle => 'Confirm delivery?';

  @override
  String orderConfirmBody(Object amount) {
    return 'This releases $amount to the seller. Only confirm once you have received your order — this cannot be undone.';
  }

  @override
  String get orderConfirmKeep => 'Not yet';

  @override
  String get orderConfirmRelease => 'Yes, release payment';

  @override
  String get orderConfirmedSuccess =>
      'Delivery confirmed. The seller has been paid.';

  @override
  String get orderCancel => 'Cancel order';

  @override
  String get orderCancelTitle => 'Cancel this order?';

  @override
  String get orderCancelBody =>
      'The order will be cancelled and nothing will be charged.';

  @override
  String get orderCancelKeep => 'Keep order';

  @override
  String get orderCancelConfirm => 'Cancel order';

  @override
  String get orderCancelledSuccess => 'Order cancelled.';

  @override
  String get orderPayNow => 'Pay now';

  @override
  String get orderActionFailed => 'Something went wrong. Please try again.';

  @override
  String get companyDashboard => 'Company dashboard';

  @override
  String get companyDashOrdersTab => 'Orders';

  @override
  String get companyDashWalletTab => 'Wallet';

  @override
  String get companyDashPayoutsTab => 'Payouts';

  @override
  String get companyDashSignInRequired =>
      'Sign in to open your company dashboard.';

  @override
  String get companyDashNoOrders => 'No orders yet.';

  @override
  String get companyDashOrdersLoadError =>
      'Could not load your orders. Check your connection.';

  @override
  String companyDashDeliverTo(Object name) {
    return 'Deliver to $name';
  }

  @override
  String get companyDashMarkFulfilled => 'Mark fulfilled';

  @override
  String get companyDashFulfilTitle => 'Mark as fulfilled?';

  @override
  String get companyDashFulfilBody =>
      'Confirm you have handed over or shipped this order. The buyer is then asked to confirm delivery, which releases your payment.';

  @override
  String get companyDashFulfilCancel => 'Not yet';

  @override
  String get companyDashFulfilConfirm => 'Mark fulfilled';

  @override
  String get companyDashFulfilledSuccess => 'Order marked as fulfilled.';

  @override
  String get walletAvailableTitle => 'Available balance';

  @override
  String get walletAvailableHint => 'Ready to withdraw';

  @override
  String get walletEscrowTitle => 'Held in escrow';

  @override
  String get walletEscrowHint =>
      'Not yours yet — released when buyers confirm delivery';

  @override
  String get walletLedgerTitle => 'Wallet activity';

  @override
  String get walletNoEntries => 'No wallet activity yet.';

  @override
  String get walletLoadError =>
      'Could not load your wallet. Check your connection.';

  @override
  String get walletKindEscrowHold => 'Held in escrow';

  @override
  String get walletKindEscrowRelease => 'Escrow released';

  @override
  String get walletKindCommission => 'Platform commission';

  @override
  String get walletKindPayout => 'Payout';

  @override
  String get walletKindRefund => 'Refund';

  @override
  String get walletKindSale => 'Sale';

  @override
  String get walletKindOther => 'Adjustment';

  @override
  String walletOrderRef(String reference) {
    return 'Order $reference';
  }

  @override
  String get payoutRequestCta => 'Request payout';

  @override
  String get payoutRequestTitle => 'Request a payout';

  @override
  String payoutAvailableNote(String amount) {
    return 'You can withdraw up to $amount.';
  }

  @override
  String get payoutAmountLabel => 'Amount (FCFA)';

  @override
  String get payoutAmountRequired => 'Enter an amount';

  @override
  String get payoutAmountInvalid => 'Enter a valid amount';

  @override
  String payoutAmountTooHigh(String amount) {
    return 'That is more than your available balance of $amount.';
  }

  @override
  String get payoutMethodLabel => 'Payout method';

  @override
  String get payoutMethodMtn => 'MTN Mobile Money';

  @override
  String get payoutMethodOrange => 'Orange Money';

  @override
  String get payoutMethodBank => 'Bank transfer';

  @override
  String get payoutDestinationLabel => 'Number or account';

  @override
  String get payoutDestinationRequired => 'Enter where to send the money';

  @override
  String get payoutDestinationNameLabel => 'Account name (optional)';

  @override
  String get payoutSubmit => 'Request payout';

  @override
  String get payoutRequested => 'Payout requested.';

  @override
  String get payoutError => 'Could not request the payout. Please try again.';

  @override
  String get payoutsEmpty => 'No payouts yet.';

  @override
  String get payoutsLoadError =>
      'Could not load your payouts. Check your connection.';

  @override
  String payoutRequestedOn(String date) {
    return 'Requested on $date';
  }

  @override
  String get homeSearchHint => 'Search items, brands, categories…';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeGreetingSubtitle => 'Find something amazing today';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeMoreCategories => 'More';

  @override
  String get splashTagline => 'Buy, Sell & Connect';

  @override
  String get upgradeRequiredTitle => 'Upgrade required';

  @override
  String get upgradeRequiredBody =>
      'Posting new listings requires a premium plan. Would you like to upgrade your subscription now?';

  @override
  String get upgradeCancel => 'Cancel';

  @override
  String get upgradeConfirm => 'Upgrade';

  @override
  String apiRequestFailed(int code) {
    return 'Request failed ($code)';
  }

  @override
  String get imagePlaceholder => 'No photo';

  @override
  String get signUpAlreadyRegistered =>
      'That email already has an account. Sign in instead.';

  @override
  String get signUpGoToSignIn => 'Sign in';

  @override
  String get updateRequiredTitle => 'This version has stopped working';

  @override
  String get updateRequiredBody =>
      'A newer version of Mambanda Market is required to carry on. Get it to return to your listings and messages.';

  @override
  String get updateDownload => 'Get the update';

  @override
  String get updateOpenStore => 'Update on Google Play';

  @override
  String get updateRetry => 'I have already updated';

  @override
  String get updateDismiss => 'Dismiss';

  @override
  String updateNudgeBody(String version) {
    return 'Version $version is ready. Update to get the latest fixes and features.';
  }

  @override
  String get updateLater => 'Later';

  @override
  String get updateDownloadedTitle => 'Update downloaded';

  @override
  String get updateRestart => 'Restart';

  @override
  String get contactSupport => 'Contact support';

  @override
  String get contactSupportSub => 'Questions, problems or feedback';

  @override
  String get supportTitle => 'Contact support';

  @override
  String get supportSubject => 'Subject';

  @override
  String get supportMessage => 'Message';

  @override
  String supportReplyTo(String email) {
    return 'We will reply to $email.';
  }

  @override
  String get supportSend => 'Send';

  @override
  String get supportSent => 'Thanks — your message has been sent.';

  @override
  String get supportFailed => 'Couldn’t send your message. Please try again.';

  @override
  String get supportTooMany =>
      'You have sent several messages recently. Please try again in an hour.';

  @override
  String get supportTooShort => 'Please add a subject and a few more words.';

  @override
  String get supportSignInRequired => 'Sign in to contact support.';

  @override
  String get updateAvailableTitle => 'A new version is available';

  @override
  String get updateBannerBody => 'Update now so you do not lose access.';

  @override
  String get updateVerySoon => 'This version stops working in under a minute';

  @override
  String updateStopsIn(String left) {
    return 'This version stops working in $left';
  }

  @override
  String updateInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String updateInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String updateInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get trendingTitle => 'Trending';

  @override
  String get promoClose => 'Close';

  @override
  String get shipFabLabel => 'Ship for me';

  @override
  String get shipTitle => 'Ship something for me';

  @override
  String get shipIntro =>
      'Tell us what you want and where it has to go. We will come back to you with a price in this chat.';

  @override
  String get shipSignInRequired => 'Sign in to ask us to ship something.';

  @override
  String get shipPathQuestion => 'What would you like shipped?';

  @override
  String get shipPathMarketTitle => 'From Mambanda';

  @override
  String get shipPathMarketBody => 'Pick something already listed here';

  @override
  String get shipPathOtherTitle => 'Something else';

  @override
  String get shipPathOtherBody => 'Paste a link or describe it';

  @override
  String get shipChange => 'Change';

  @override
  String get shipPickProduct => 'Choose a product';

  @override
  String get shipLinkLabel => 'Link to the product';

  @override
  String get shipLinkLabelOptional => 'Link to the product (optional)';

  @override
  String get shipLinkHint => 'Where you saw it — https://…';

  @override
  String get shipDescriptionLabel => 'What is it?';

  @override
  String get shipDescriptionHint =>
      'Make, model, colour, size — whatever helps us find the right one';

  @override
  String get shipItemRequired => 'Describe it, or paste a link above';

  @override
  String get shipPhotosLabel => 'Photos';

  @override
  String get shipPhotosHint => 'Optional. A screenshot counts.';

  @override
  String get shipPhotoLimit => 'Six photos is the most we need.';

  @override
  String get shipCategoryLabel => 'What kind of thing is it?';

  @override
  String get shipCategoryRequired => 'Choose a category';

  @override
  String get shipChooseCategory => 'Choose a category';

  @override
  String get shipSizeLabel => 'How big is it?';

  @override
  String get shipSizeRequired => 'Choose a size';

  @override
  String get shipSizeCustomLabel => 'Describe the size';

  @override
  String get shipSizeCustomHint => 'Roughly how big and how heavy';

  @override
  String get shipSizeCustomRequired => 'Tell us roughly how big it is';

  @override
  String get shipSizeNoPresets =>
      'Tell us roughly how big and how heavy it is.';

  @override
  String get shipSizeOther => 'Something else';

  @override
  String get shipRouteTitle => 'Where it travels';

  @override
  String get shipFromLabel => 'Coming from';

  @override
  String get shipFromRequired => 'Where is it coming from?';

  @override
  String get shipToLabel => 'Going to';

  @override
  String get shipToRequired => 'Where should we deliver it?';

  @override
  String get shipOther => 'Somewhere else';

  @override
  String get shipOtherPlace => 'Where?';

  @override
  String get shipBudgetLabel => 'Your budget';

  @override
  String get shipBudgetHint =>
      'Optional — it helps us tell you quickly if it is doable';

  @override
  String get shipContactTitle => 'How we reach you';

  @override
  String get shipNameLabel => 'Your name';

  @override
  String get shipPhoneLabel => 'Phone number';

  @override
  String get shipPhoneRequired => 'We need a number to reach you on';

  @override
  String get shipAddressLabel => 'Delivery address';

  @override
  String get shipAddressHint => 'Optional — a landmark is fine';

  @override
  String get shipNoteLabel => 'Anything else we should know?';

  @override
  String get shipStepItem => 'Item';

  @override
  String get shipStepRoute => 'Route';

  @override
  String get shipStepQuote => 'Price';

  @override
  String get shipStepConfirm => 'Confirm';

  @override
  String get shipBack => 'Back';

  @override
  String get shipContinue => 'Continue';

  @override
  String get shipConfirmRequest => 'Confirm request';

  @override
  String get shipRouteIntro => 'Where do we collect it, and where does it go?';

  @override
  String get shipQuoteTitle => 'Choose a delivery option';

  @override
  String shipQuoteIntro(String route) {
    return 'Prices for $route. You pay the courier when it arrives.';
  }

  @override
  String get shipQuoteLoading => 'Working out your price…';

  @override
  String get shipQuoteFailed => 'We could not get a price right now.';

  @override
  String get shipRetry => 'Try again';

  @override
  String get shipQuoteManualTitle => 'We’ll quote you in the chat';

  @override
  String get shipQuoteManualBody =>
      'This route or size isn’t on our price list yet. Send the request and we’ll come back with a price.';

  @override
  String shipEtaDays(int min, int max) {
    return '$min–$max days';
  }

  @override
  String shipEtaDaysOne(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String shipEtaUpTo(int n) {
    return 'up to $n days';
  }

  @override
  String get shipEtaSameDay => 'Same day';

  @override
  String get shipPayOnDelivery => 'Pay on delivery';

  @override
  String shipPayOnDeliveryAmount(String price) {
    return '$price · pay on delivery';
  }

  @override
  String shipCollected(String price) {
    return 'Paid $price on delivery';
  }

  @override
  String shipCodBannerTitle(String price) {
    return 'Pay $price to the courier';
  }

  @override
  String get shipCodBannerBody =>
      'Cash on delivery. Nothing to pay before it arrives.';

  @override
  String get shipSummaryTitle => 'Your request';

  @override
  String get shipSummaryItem => 'Item';

  @override
  String get shipSummaryRoute => 'Route';

  @override
  String get shipSummarySize => 'Size';

  @override
  String get shipSummaryTier => 'Delivery';

  @override
  String get shipSummaryPrice => 'Price';

  @override
  String get shipSummaryPriceManual => 'Quoted in the chat';

  @override
  String get shipConfirmedTitle => 'Shipment confirmed!';

  @override
  String shipConfirmedBody(String price) {
    return 'We’ve booked it. Pay $price to the courier when it arrives.';
  }

  @override
  String get shipRequestSentTitle => 'Request sent';

  @override
  String get shipRequestSentBody => 'We’ll come back with a price in the chat.';

  @override
  String get shipReferenceLabel => 'Reference';

  @override
  String get shipViewTracking => 'View tracking';

  @override
  String get shipDownloadConfirmation => 'Download confirmation';

  @override
  String get shipBackToHome => 'Back to home';

  @override
  String get shipOpenChat => 'Open the chat';

  @override
  String get shipTabActive => 'Active';

  @override
  String get shipTabPast => 'Past';

  @override
  String get shipNoneActive => 'Nothing on the way';

  @override
  String get shipNonePast => 'No past shipments';

  @override
  String get shipArrivingToday => 'Arriving today';

  @override
  String shipArrivingIn(String days) {
    return 'Arriving in $days';
  }

  @override
  String get shipArrivingLate => 'Running late — check the chat';

  @override
  String get shipCurrentLocation => 'Current location';

  @override
  String get shipOpenInMaps => 'Open in maps';

  @override
  String shipNewPriceTitle(String price) {
    return 'New price: $price';
  }

  @override
  String get shipNewPriceBody =>
      'We adjusted the price for this request. Accept it to go ahead.';

  @override
  String shipNewPriceUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get shipAcceptPrice => 'Accept price';

  @override
  String get shipAccepted => 'Accepted. We’re on it.';

  @override
  String get shipAcceptFailed => 'Could not accept the price. Try again.';

  @override
  String get shipDocumentsTitle => 'Documents';

  @override
  String get shipDocConfirmation => 'Booking confirmation';

  @override
  String get shipDocReceipt => 'Delivery receipt';

  @override
  String get shipDocOpen => 'Open';

  @override
  String get shipDocShare => 'Share';

  @override
  String get shipDocNone => 'Your confirmation will appear here shortly.';

  @override
  String get shipDocNotReady => 'Not ready yet — try again in a moment.';

  @override
  String get shipDocOpenFailed => 'Could not open the document.';

  @override
  String shipDocEmailed(String email) {
    return 'Also sent to $email';
  }

  @override
  String get locOpenInMaps => 'Open in Maps';

  @override
  String get locStop => 'Stop';

  @override
  String get locPinTitle => 'Location';

  @override
  String get locLiveTitle => 'Live location';

  @override
  String get locLiveEnded => 'Live location ended';

  @override
  String get locLiveStopped => 'Sharing stopped';

  @override
  String locUntil(String time) {
    return 'until $time';
  }

  @override
  String locUpdated(String time) {
    return 'updated $time';
  }

  @override
  String get locShareOnce => 'Send my location';

  @override
  String get locShareLive => 'Share live location';

  @override
  String get locChooseDuration => 'How long should we share it?';

  @override
  String get locFor15 => '15 minutes';

  @override
  String get locFor1h => '1 hour';

  @override
  String get locFor8h => '8 hours';

  @override
  String get locSharingBanner => 'Sharing your live location';

  @override
  String get locServicesOff => 'Turn on location to share where you are.';

  @override
  String get locDenied =>
      'Mambanda needs location permission to share where you are.';

  @override
  String get locDeniedForever =>
      'Location is blocked for Mambanda. Turn it on in Settings.';

  @override
  String get locFailed => 'We could not read your location just now.';

  @override
  String get shipPickupTitle => 'Pickup';

  @override
  String get shipDeliveryTitle => 'Delivery';

  @override
  String get shipDetailsTitle => 'Details';

  @override
  String get shipPickupAddressLabel => 'Pickup address';

  @override
  String get shipPickupAddressHint =>
      'Shop, street or landmark — whatever we should look for';

  @override
  String get shipPickupNameLabel => 'Who we collect from';

  @override
  String get shipPickupNameHint => 'The seller, the shop, a friend';

  @override
  String get shipPickupPhoneLabel => 'Their phone';

  @override
  String get shipDeliveryNameHint => 'Leave yours, or whoever receives it';

  @override
  String get shipSizeChoose => 'Choose a size';

  @override
  String get shipSubmit => 'Send the request';

  @override
  String get shipFixFields => 'A few things still need filling in.';

  @override
  String get shipUploadFailed => 'Your photos would not upload. Try again.';

  @override
  String get shipFailed => 'Could not send your request. Try again.';

  @override
  String get shipCreated => 'Sent. We will reply here.';

  @override
  String get shipUnavailable => 'Shipping requests are not open yet.';

  @override
  String get shipTooMany => 'You already have requests waiting for a reply.';

  @override
  String get shipListingGone => 'That product is no longer available.';

  @override
  String get shipPickerTitle => 'Choose a product';

  @override
  String get shipPickerSearchHint => 'Search by name…';

  @override
  String get shipPickerFavorites => 'Your saved items';

  @override
  String get shipPickerSuggested => 'On the marketplace';

  @override
  String get shipPickerNoMatch => 'Nothing matches that.';

  @override
  String get shipThreadTitle => 'Shipping request';

  @override
  String get shipStatusNew => 'Waiting for a reply';

  @override
  String get shipStatusReviewing => 'We are looking at it';

  @override
  String get shipStatusQuoted => 'You have a price';

  @override
  String get shipStatusAccepted => 'Accepted';

  @override
  String get shipStatusSourcing => 'We are getting it';

  @override
  String get shipStatusInTransit => 'On the way';

  @override
  String get shipStatusDelivered => 'Delivered';

  @override
  String get shipStatusCancelled => 'Cancelled';

  @override
  String get shipStatusDeclined => 'We could not take this on';

  @override
  String get shipStatusExpired => 'The price has expired';

  @override
  String get supportUnavailable => 'Support chat is not open yet.';

  @override
  String get supportThreadTitle => 'Support';

  @override
  String get shipMyShipments => 'My shipments';

  @override
  String get shipNewRequest => 'Ask us to ship something';

  @override
  String get shipNoneYet => 'No shipments yet';

  @override
  String get shipNoneYetBody =>
      'Ask us to ship a product and you will be able to follow it from here.';

  @override
  String get shipTrackingTitle => 'Where it is';

  @override
  String get shipNoTrackingYet =>
      'Nothing to follow yet. We will update this as it moves.';

  @override
  String get shipLastSeen => 'Last seen';

  @override
  String get shipChatAbout => 'Chat about this';

  @override
  String shipQuotedAt(Object price) {
    return 'Quoted at $price';
  }

  @override
  String shipRoute(Object from, Object to) {
    return '$from → $to';
  }

  @override
  String get trackReceived => 'We have your request';

  @override
  String get trackSourcing => 'Getting the item';

  @override
  String get trackPickedUp => 'Picked up';

  @override
  String get trackInTransit => 'On the way';

  @override
  String get trackCustoms => 'At customs';

  @override
  String get trackArrived => 'Arrived in the country';

  @override
  String get trackOutForDelivery => 'Out for delivery';

  @override
  String get trackDelivered => 'Delivered';

  @override
  String get trackDelayed => 'Delayed';

  @override
  String get trendTabNow => 'Trending now';

  @override
  String get trendTabNear => 'Near you';

  @override
  String get trendTabForYou => 'Because you like';

  @override
  String get trendSaves => 'saves';

  @override
  String get trendViews => 'views';

  @override
  String get trendMakeOffer => 'Make an offer';

  @override
  String get trendBuy => 'Buy';

  @override
  String get trendJustNow => 'just now';

  @override
  String trendHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String trendDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get deliveryTitle => 'Mambanda Delivery';

  @override
  String get deliveryHeroTitle => 'Need something moved?';

  @override
  String get deliveryHeroBody =>
      'Pickup and delivery across Douala. Tracked live, and you pay the courier when it arrives.';

  @override
  String get deliveryShipCta => 'Ship something';

  @override
  String deliveryCounts(int active, int past) {
    return '$active active · $past delivered';
  }

  @override
  String get deliveryNoShipmentsYet => 'No shipments yet';

  @override
  String get deliveryTagline => 'Tracked · Pay on delivery';

  @override
  String get deliveryOptionsTitle => 'What do you want to do?';

  @override
  String get deliveryOptionsBody =>
      'Choose how you want to use our delivery service.';

  @override
  String get deliveryOptPurchaseTitle => 'Deliver my purchase';

  @override
  String get deliveryOptPurchaseBody =>
      'Bought something on Mambanda? We\'ll bring it to you.';

  @override
  String get deliveryOptPurchaseCta => 'Arrange delivery';

  @override
  String get deliveryOptShipTitle => 'Ship something';

  @override
  String get deliveryOptShipBody =>
      'Need to send an item to someone? Get a price now.';

  @override
  String get deliveryOptShipCta => 'Get a price';

  @override
  String get deliveryOptBuyTitle => 'Buy & deliver';

  @override
  String get deliveryOptBuyBody =>
      'Found something outside Mambanda? Paste the link and we\'ll fetch it.';

  @override
  String get deliveryOptBuyCta => 'Send the link';

  @override
  String deliveryStatOnTheWay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n packages on the way',
      one: '1 package on the way',
      zero: 'Nothing on the way',
    );
    return '$_temp0';
  }

  @override
  String deliveryStatDelivered(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n delivered',
      one: '1 delivered',
      zero: 'No deliveries yet',
    );
    return '$_temp0';
  }

  @override
  String get deliveryStatTagline => 'Tracked · Pay on delivery';

  @override
  String get shipBannerOnTheWay => 'Your package is on the way!';

  @override
  String get shipBannerBooked => 'We\'ve got your request';

  @override
  String get shipBannerQuoted => 'Your price is ready';

  @override
  String get shipBannerDelivered => 'Delivered!';

  @override
  String get shipBannerClosed => 'This request is closed';

  @override
  String shipPackageIn(String place) {
    return 'Your package is in $place';
  }

  @override
  String shipUpdatedAgo(String when) {
    return 'Updated $when';
  }

  @override
  String get shipJustNow => 'just now';

  @override
  String shipMinutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String shipHoursAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String shipDaysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days ago',
      one: 'yesterday',
    );
    return '$_temp0';
  }

  @override
  String get shipTrackPackage => 'Track package';

  @override
  String get shipViewDetails => 'View details';

  @override
  String get shipDocumentsAndReceipt => 'Documents & receipt';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty =>
      'Nothing yet. Updates on your deliveries, orders and offers will show up here.';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsOpenError => 'Could not load your notifications.';

  @override
  String get notificationsPrefTitle => 'Offers & news';

  @override
  String get notificationsPrefSub =>
      'Deals, tips and what\'s new. Delivery and order updates always arrive.';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get notificationChannelMessagesDesc =>
      'New messages from buyers and sellers.';

  @override
  String get notificationChannelShipping => 'Deliveries';

  @override
  String get notificationChannelShippingDesc =>
      'Your parcel\'s status, price and checkpoints.';

  @override
  String get notificationChannelOrders => 'Orders';

  @override
  String get notificationChannelOrdersDesc =>
      'Payments, shipping and delivery of your orders.';

  @override
  String get notificationChannelAnnouncements => 'News & offers';

  @override
  String get notificationChannelAnnouncementsDesc =>
      'Announcements, deals and messages from Mambanda.';

  @override
  String get notifKindListing => 'Your listing';

  @override
  String get notifKindFromMambanda => 'From Mambanda';

  @override
  String get notifKindUpdate => 'Update';

  @override
  String get notifActionChat => 'Open the chat';

  @override
  String get notifActionTrack => 'Track package';

  @override
  String get notifActionOrder => 'View order';

  @override
  String get notifActionListing => 'View listing';

  @override
  String get notifActionLink => 'Open link';

  @override
  String get notifActionOpen => 'Open';

  @override
  String get backAgainToExit => 'Press back again to exit';

  @override
  String get deleteAccountWarning =>
      'Your profile, settings, saved items and listings are deleted. Your shipment history and conversations are kept for security and auditing.';

  @override
  String deleteAccountSendsTo(String email) {
    return 'We will email a confirmation link to $email. The deletion only happens once you open it.';
  }

  @override
  String get deleteAccountReason => 'Reason for leaving (optional)';

  @override
  String get deleteAccountContinue => 'Send confirmation';

  @override
  String get deleteAccountSent => 'Check your email to confirm the deletion.';

  @override
  String get deleteAccountFailed =>
      'Could not start the deletion. Please try again.';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAccountIrreversible => 'This cannot be undone.';

  @override
  String get authEmailUndeliverable =>
      'We could not send the confirmation email just now. This is on our side — you can continue with Google, or try again in a few minutes.';

  @override
  String get authInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authWeakPassword =>
      'That password is too weak. Use at least 8 characters.';

  @override
  String get authEmailInvalid => 'That email address does not look valid.';

  @override
  String get authLinkExpired =>
      'That link has expired or has already been used. Please request a new one.';

  @override
  String get authGenericFailure => 'Something went wrong. Please try again.';

  @override
  String get sellerDashAnalytics => 'Analytics';

  @override
  String get priceNegotiable => 'Negotiable';

  @override
  String priceNegotiableAmount(String price) {
    return '$price · Negotiable';
  }

  @override
  String get createPriceOptionalLabel => 'Price (FCFA) — optional';

  @override
  String get createPriceNegotiableHelper =>
      'Buyers see it as your asking price, open to offers. Leave it empty to show just “Negotiable”.';

  @override
  String get priceOnRequest => 'On request';

  @override
  String get priceFree => 'Free';

  @override
  String priceFrom(String price) {
    return 'From $price';
  }

  @override
  String pricePerHour(String price) {
    return '$price/hr';
  }

  @override
  String pricePerDay(String price) {
    return '$price/day';
  }

  @override
  String get listingKindProduct => 'Product';

  @override
  String get listingKindService => 'Service';

  @override
  String get listingKindJob => 'Job';

  @override
  String get createKindLabel => 'What are you listing?';

  @override
  String get createKindProductHint =>
      'Something physical you will hand over or deliver.';

  @override
  String get createKindServiceHint =>
      'Work you do — repairs, beauty, tutoring, transport.';

  @override
  String get createKindJobHint => 'A position you are hiring for.';

  @override
  String get createCategoryAutoPicked =>
      'Filled in from the type above. Tap to choose a more specific one.';

  @override
  String get createPriceModeLabel => 'Pricing';

  @override
  String get priceModeFixed => 'Fixed price';

  @override
  String get priceModeFromLabel => 'Starting at';

  @override
  String get priceModeHourly => 'Per hour';

  @override
  String get priceModeDaily => 'Per day';

  @override
  String get createPhotos => 'Photos';

  @override
  String get createPhotosOptional => 'Optional for services and jobs.';

  @override
  String get createLocationHelperService =>
      'Where you work, so buyers nearby can find you.';

  @override
  String get chatReportMessage => 'Report message';

  @override
  String get chatHeldLabel => 'Being reviewed — not delivered yet';

  @override
  String get chatRejectedLabel => 'Not delivered';

  @override
  String get chatAskReview => 'Ask for a review';

  @override
  String get chatReviewRequested => 'Review requested';

  @override
  String get chatAppealTitle => 'Ask for a review';

  @override
  String get chatAppealBody =>
      'Someone from our team will look at this message again. Add anything that explains it (optional).';

  @override
  String get chatAppealHint => 'Explain the context (optional)';

  @override
  String get chatAppealSend => 'Send request';

  @override
  String get chatAppealSent => 'Thanks — we\'ll take another look.';

  @override
  String get chatAppealError => 'Could not send the request. Try again.';

  @override
  String get chatScreeningNotice =>
      'Messages are checked automatically to protect you from scams.';

  @override
  String get chatScreeningLearnMore => 'Learn more';

  @override
  String get hubNeedsChangesTitle => 'Needs changes';

  @override
  String get hubNeedsChangesBody => 'Hidden until you update it:';

  @override
  String get hubFixNow => 'Fix now';

  @override
  String get hubHiddenByTeam =>
      'Hidden by Mambanda. Contact support to ask why.';

  @override
  String get listingReviewLive => 'Thanks! Your listing is live again.';

  @override
  String get listingReviewStill => 'Saved, but still to fix:';

  @override
  String get createDetailsTitle => 'Details';

  @override
  String get createDetailsHelp =>
      'Buyers filter on these — the more you fill in, the easier you are to find.';

  @override
  String createDetailsMissing(String fields) {
    return 'Please fill in: $fields';
  }

  @override
  String get createDetailsRequired => 'Required';

  @override
  String get createDetailsNumber => 'Enter a number in range';

  @override
  String get detailsYes => 'Yes';

  @override
  String get homeAnnouncementClose => 'Close';

  @override
  String get walletTitle => 'My wallet';

  @override
  String get walletMenuSubtitle => 'Referral earnings and withdrawals';

  @override
  String get walletOpen => 'Open my wallet';

  @override
  String get walletBalance => 'Balance';

  @override
  String get walletWithdraw => 'Withdraw';

  @override
  String walletMinimum(String amount) {
    return 'Minimum withdrawal: $amount';
  }

  @override
  String walletRewardExplainer(String amount) {
    return 'You earn $amount each time a friend you invited completes their first purchase.';
  }

  @override
  String get walletRewardOff =>
      'Referral rewards will show here when they are switched on.';

  @override
  String get walletWithdrawals => 'Withdrawals';

  @override
  String get walletStatusPaid => 'Sent';

  @override
  String get walletStatusRejected => 'Not sent — back in your balance';

  @override
  String get walletStatusRequested => 'Requested — we’ll send it soon';

  @override
  String get walletHistory => 'History';

  @override
  String get walletEmpty => 'Nothing yet. Invite friends to start earning.';

  @override
  String get walletEntryReward => 'Referral reward';

  @override
  String get walletEntryMilestone => 'Referral milestone bonus';

  @override
  String get walletEntryCommission => 'Commission on a friend\'s subscription';

  @override
  String get walletEntryWithdrawal => 'Withdrawal';

  @override
  String get walletEntryReversal => 'Withdrawal returned';

  @override
  String get walletEntryAdjustment => 'Adjustment';

  @override
  String get walletWithdrawDone =>
      'Request sent — you’ll get a notification when the money is on its way.';

  @override
  String get walletWithdrawHelp =>
      'We send it to your mobile money number, usually within a day.';

  @override
  String get walletNumber => 'Mobile money number';

  @override
  String get walletAmount => 'Amount';

  @override
  String get walletWithdrawSubmit => 'Request withdrawal';

  @override
  String walletErrorMinimum(String amount) {
    return 'The minimum is $amount.';
  }

  @override
  String get walletErrorBalance => 'That is more than your balance.';

  @override
  String get walletErrorNumber =>
      'Enter a Cameroonian mobile number, e.g. 677 12 34 56.';

  @override
  String get walletErrorGeneric => 'The request could not be sent. Try again.';

  @override
  String inviteEarn(String amount) {
    return 'Earn $amount for every friend who signs up with your code.';
  }

  @override
  String get navSell => 'Sell';

  @override
  String get guestGateBody =>
      'It\'s free, and keeps your saved items, messages and orders in one place.';

  @override
  String get sellSignInRequired => 'Sign in to sell on Mambanda Market.';

  @override
  String get messageSignInRequired => 'Sign in to message the seller.';

  @override
  String get guestAccountTitle => 'Your Mambanda account';

  @override
  String get guestAccountBody =>
      'Sign in to buy, sell, message sellers and track your orders.';

  @override
  String get guestWelcome => 'Welcome to Mambanda Market 👋';

  @override
  String get messagesPickThread => 'Pick a conversation to read it here.';

  @override
  String get shareLinkCopied => 'Link copied. Paste it anywhere to share.';

  @override
  String get shopShare => 'Share shop';

  @override
  String shopShareSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items on Mambanda Market',
      one: '1 item on Mambanda Market',
      zero: 'Shop on Mambanda Market',
    );
    return '$_temp0';
  }

  @override
  String get shopShareFailed => 'Couldn\'t share this shop. Please try again.';

  @override
  String get searchShops => 'Shops';

  @override
  String get backToTop => 'Back to top';

  @override
  String shopItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items yet',
    );
    return '$_temp0';
  }

  @override
  String get locationDeniedWeb =>
      'Location is blocked for this site. Allow it from the icon beside the web address, then try again.';

  @override
  String get shareCopyManualTitle => 'Copy this link to share it';

  @override
  String get detailCategory => 'Category';

  @override
  String get detailWarranty => 'Seller warranty';

  @override
  String detailInStock(int count) {
    return 'In stock: $count';
  }

  @override
  String detailShowAllDetails(int count) {
    return 'Show all $count details';
  }

  @override
  String get detailShowFewerDetails => 'Show fewer';

  @override
  String get detailHighlights => 'Highlights';

  @override
  String get detailBySeller => 'Details provided by the seller.';

  @override
  String get detailDescription => 'Description';

  @override
  String get detailShowMore => 'Show more';

  @override
  String get detailShowLess => 'Show less';

  @override
  String get detailNoDescriptionYet =>
      'The seller hasn\'t added a description.';

  @override
  String get detailNegotiableChip => 'Negotiable';

  @override
  String get detailDeliveryQuote => 'Delivery: ask Mambanda for a quote';

  @override
  String get detailBuyerTipsTitle => 'Before you pay';

  @override
  String detailBuyerTipsMore(int count) {
    return 'See all tips ($count)';
  }

  @override
  String get tipDefault1 => 'See and test the item before you pay.';

  @override
  String get tipDefault2 => 'Meet in a busy public place, in daylight.';

  @override
  String get tipDefault3 =>
      'Never send a Mobile Money deposit to someone you haven\'t met.';

  @override
  String get tipProtected =>
      'Protected purchase: pay in the app, never outside it.';

  @override
  String get ctaQuote => 'Ask for a quote';

  @override
  String get ctaApply => 'Apply';

  @override
  String get ctaVisit => 'Ask for a visit';

  @override
  String get sellerPrivate => 'Private seller';

  @override
  String get sellerShop => 'Shop';

  @override
  String get sellerShopVerified => 'Verified shop';

  @override
  String get sellerBusinessVerified => 'Verified business';

  @override
  String sellerListings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings',
      one: '1 listing',
    );
    return '$_temp0';
  }

  @override
  String sellerMemberSince(String monthYear) {
    return 'Member since $monthYear';
  }

  @override
  String get sellerNew => 'New on Mambanda';

  @override
  String sellerReviews(String avg, int count) {
    return '$avg · $count reviews';
  }

  @override
  String get sellerViewShop => 'View shop';

  @override
  String get priceNegShort => 'neg.';

  @override
  String priceFromShort(String price) {
    return 'From $price';
  }

  @override
  String get createWhatTitle => 'What are you selling?';

  @override
  String createKindLine(String kind) {
    return '$kind · change';
  }

  @override
  String categoryPickerSomethingElse(String name) {
    return 'Something else in $name';
  }

  @override
  String createPhotoCount(int count, int max) {
    return '$count/$max';
  }

  @override
  String createPhotoMax(int max) {
    return 'You can add up to $max photos.';
  }

  @override
  String get createCoverBadge => 'Cover';

  @override
  String get createCoverHint => 'The first photo is the cover.';

  @override
  String createPhotoTipsTitle(int count) {
    return 'Photos that sell ($count)';
  }

  @override
  String createPhotoMin(int count) {
    return 'Listings like this do best with at least $count photos.';
  }

  @override
  String createDetailsProgress(int done, int total) {
    return '$done of $total filled · buyers filter by these';
  }

  @override
  String createDetailsMore(int count) {
    return 'More details (optional) · $count';
  }

  @override
  String get createDetailsRecommended => 'recommended';

  @override
  String get createConditionPick => 'Choose the condition';

  @override
  String createTitleSuggestion(String title) {
    return 'Suggested title: $title';
  }

  @override
  String get createTitleUse => 'Use';

  @override
  String get createTitleUsed => 'Title replaced';

  @override
  String get createUndo => 'Undo';

  @override
  String get createDescPrompts => 'Buyers often ask:';

  @override
  String createPriceLabelCustom(String label) {
    return '$label (FCFA)';
  }

  @override
  String createPriceCheck(String price) {
    return '$price for this item — is that right?';
  }

  @override
  String get createPriceCheckYes => 'Yes, publish';

  @override
  String get createPriceCheckFix => 'Change the price';

  @override
  String get createLocationLabel => 'Neighbourhood, town';

  @override
  String get createLocationExample => 'e.g. Bonamoussadi, Douala';

  @override
  String createEditNewDetails(String category) {
    return 'New: $category listings now have details. Fill them in to show up in filters.';
  }

  @override
  String get shareMenuTitle => 'Share this listing';

  @override
  String get shareCopyLink => 'Copy link';

  @override
  String get shareCopied => 'Link copied';

  @override
  String get shareWhatsApp => 'Send on WhatsApp';

  @override
  String get shareFacebook => 'Share on Facebook';

  @override
  String get shareMoreOptions => 'More options…';

  @override
  String get momoWaitingTitle => 'Waiting for your approval';

  @override
  String get momoWaitingBody =>
      'Approve the MTN MoMo prompt on your phone (or dial *126#). This page updates by itself.';

  @override
  String get momoPaid => 'Payment received.';

  @override
  String momoFailed(String reason) {
    return 'The payment was not completed: $reason';
  }

  @override
  String get shipCarriersTitle => 'Delivery companies';

  @override
  String get shipCarriersIntro =>
      'Book directly with a verified delivery company.';

  @override
  String shipCarrierRiders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riders available',
      one: '1 rider available',
      zero: 'No rider free right now',
    );
    return '$_temp0';
  }

  @override
  String shipCarrierEtaHours(int min, int max) {
    return '$min–$max h';
  }

  @override
  String get shipCarrierBestPrice => 'Best price';

  @override
  String shipCarrierBooked(String name) {
    return 'Booked with $name. They will confirm shortly.';
  }

  @override
  String get shipCarrierUnavailable =>
      'This company can no longer take this route. Choose another option.';

  @override
  String get shipSummaryCarrier => 'Delivery company';

  @override
  String get chatRiderLabel => '🛵 Rider';

  @override
  String get chatCourierTitle => 'Your delivery';

  @override
  String get chatCourierHouse => 'Mambanda Delivery';

  @override
  String get chatCourierCompany => 'Delivery company';

  @override
  String chatCourierPromise(String date) {
    return 'Expected by $date';
  }

  @override
  String chatCourierDeliveredOn(String date) {
    return 'Delivered $date';
  }

  @override
  String chatCourierLastPlace(String place) {
    return 'Last seen: $place';
  }

  @override
  String get chatCourierTrack => 'Track';

  @override
  String get chatCourierCall => 'Call';

  @override
  String get chatCourierProduct => 'Product';

  @override
  String get chatCourierNoContact =>
      'This company has not listed a phone number yet. Track the delivery or write to us here.';

  @override
  String get payDeliveryTitle => 'Delivery';

  @override
  String get payBadgeCheapest => 'Cheapest';

  @override
  String get payBadgeFastest => 'Fastest';

  @override
  String get payEtaSameDay => 'Same day';

  @override
  String payEtaDays(int min, int max) {
    return '$min–$max days';
  }

  @override
  String get payEtaSeller => 'Arranged with the seller';

  @override
  String get payDeliveryArea => 'Neighbourhood (for an exact delivery price)';

  @override
  String get payDeliveryAreaNone => 'Not in the list';

  @override
  String get payDeliveryLoading => 'Checking delivery prices…';

  @override
  String get payDeliverySellerOnly =>
      'Mambanda delivery isn\'t priced for this address yet, so the seller delivers.';

  @override
  String get payMethodCash => 'Cash on delivery';

  @override
  String get payProtectMomo =>
      'Mambanda holds your money until you confirm the order arrived as described. Not happy? Open a dispute before release.';

  @override
  String get payProtectCash =>
      'You pay the courier on delivery. No Mambanda protection on cash orders.';

  @override
  String get payProtectDirect => 'This shop is paid as soon as you pay.';

  @override
  String get checkoutDeliveryLine => 'Delivery';

  @override
  String get checkoutOrderCod => 'Order, pay on delivery';

  @override
  String get checkoutCodPlaced =>
      'Order placed. Pay the courier in cash when it arrives.';

  @override
  String get moneyTitle => 'Your money';

  @override
  String get moneyHeldTitle => 'Held by Mambanda';

  @override
  String moneyHeldBody(int days) {
    return 'The seller can see you paid, but can\'t touch the money until you confirm or the $days-day window after delivery ends.';
  }

  @override
  String get moneyFrozenTitle => 'Frozen, dispute open';

  @override
  String get moneyFrozenBody =>
      'Nobody is paid while the desk looks into it. You\'ll hear back within 48 h in your support chat.';

  @override
  String get moneyReleasedTitle => 'Released to the seller';

  @override
  String get moneyReleasedBody =>
      'Thanks for confirming. The seller has been paid.';

  @override
  String get moneyCashTitle => 'Pay on delivery';

  @override
  String moneyCashBody(String amount) {
    return 'You pay the courier $amount in cash. Cash orders aren\'t protected by Mambanda.';
  }

  @override
  String moneyAutoRelease(String date) {
    return 'Releases to the seller on its own on $date, unless you open a dispute.';
  }

  @override
  String get stepWaitingPayment => 'Waiting for payment';

  @override
  String get stepPaid => 'Paid';

  @override
  String get stepPaidCash => 'Ordered, cash on delivery';

  @override
  String get stepPacking => 'Seller packing';

  @override
  String get stepPackingBody => 'The seller prepares it for the courier';

  @override
  String get stepOnTheWay => 'On the way';

  @override
  String get stepDelivered => 'Delivered';

  @override
  String stepDeliveredBody(int days) {
    return 'Confirm within $days days, or it releases on its own';
  }

  @override
  String get stepReleased => 'Released to seller';

  @override
  String get stepReleasedBody => 'The seller is paid after commission';

  @override
  String get stepCashPaid => 'Paid in cash';

  @override
  String get orderReleaseCta => 'It arrived, release payment';

  @override
  String get orderDisputeCta => 'Something\'s wrong';

  @override
  String get orderOpenSupportChat => 'Open the support chat';

  @override
  String get disputeTitle => 'What went wrong?';

  @override
  String get disputeNotArrived => 'It never arrived';

  @override
  String get disputeNotAsDescribed => 'Not as described';

  @override
  String get disputeDamaged => 'Arrived damaged';

  @override
  String get disputeWrongItem => 'Wrong item';

  @override
  String get disputeOther => 'Something else';

  @override
  String get disputeDetailsHint => 'Tell us more (optional)';

  @override
  String get disputeSubmit => 'Freeze payment and contact Mambanda';

  @override
  String get disputeOpened =>
      'Payment frozen. We\'ll answer in your support chat.';

  @override
  String get salesTitle => 'Sales';

  @override
  String get salesOpen => 'Sales and withdrawals';

  @override
  String get salesRangeWeek => 'Week';

  @override
  String get salesRangeMonth => 'Month';

  @override
  String get salesRangeAll => 'All';

  @override
  String get salesAvailable => 'Available';

  @override
  String get salesAvailableHint => 'FCFA · ready to withdraw';

  @override
  String get salesHeld => 'Held';

  @override
  String salesHeldHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'FCFA · $count orders on the way',
      one: 'FCFA · 1 order on the way',
      zero: 'FCFA · nothing on the way',
    );
    return '$_temp0';
  }

  @override
  String get salesWithdrawCta => 'Withdraw to MoMo';

  @override
  String salesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders',
      one: '1 order',
    );
    return '$_temp0';
  }

  @override
  String get salesStateHeld => 'Held';

  @override
  String get salesStateReleased => 'Released';

  @override
  String get salesStateFrozen => 'Disputed';

  @override
  String get salesStateRefunded => 'Refunded';

  @override
  String get salesStateCash => 'Cash';

  @override
  String get salesStateUnpaid => 'Unpaid';

  @override
  String salesFootnote(String percent) {
    return 'Commission $percent% per sale, shown on every order. Mambanda delivery is paid to the courier and never counted as your sale.';
  }

  @override
  String get salesEmpty => 'No sales in this period yet.';

  @override
  String get salesLoadError => 'Couldn\'t load your sales. Pull to try again.';

  @override
  String get withdrawTitle => 'Withdraw';

  @override
  String withdrawAvailable(String amount) {
    return 'Available: $amount';
  }

  @override
  String get withdrawAll => 'All';

  @override
  String get withdrawFee => 'Transfer fee';

  @override
  String get withdrawYouReceive => 'You receive';

  @override
  String withdrawRules(String limit, int hours) {
    return 'Withdrawals over $limit in a day are checked by the desk first. New payout numbers wait $hours h.';
  }

  @override
  String withdrawCta(String amount) {
    return 'Withdraw $amount';
  }

  @override
  String get withdrawAddNumber => 'Add a MoMo number';

  @override
  String get withdrawNumberLabel => 'Mobile money number';

  @override
  String get withdrawSaveNumber => 'Save number';

  @override
  String withdrawNumberChecked(String name) {
    return 'Account name: $name · checked by MTN';
  }

  @override
  String get withdrawNumberUnchecked =>
      'Not checked by MTN: the desk confirms the payout';

  @override
  String withdrawNumberWaiting(String date) {
    return 'New number: usable from $date';
  }

  @override
  String get withdrawOrangeNote =>
      'Orange Money withdrawals are sent by the desk.';

  @override
  String withdrawSentTitle(String amount) {
    return '$amount on its way';
  }

  @override
  String withdrawSentBody(String ref) {
    return 'Usually lands in a few minutes. Reference $ref.';
  }

  @override
  String get withdrawQueuedTitle => 'Withdrawal requested';

  @override
  String withdrawQueuedReview(String ref) {
    return 'The desk checks it first, usually the same day. Reference $ref.';
  }

  @override
  String withdrawQueuedHold(String date, String ref) {
    return 'It goes out when your new number\'s waiting period ends ($date). Reference $ref.';
  }

  @override
  String get withdrawBack => 'Back to sales';

  @override
  String withdrawTooLow(String amount) {
    return 'The smallest withdrawal is $amount';
  }

  @override
  String get withdrawTooHigh => 'That\'s more than your available balance';

  @override
  String get withdrawNoNumber => 'Add a number to withdraw to';

  @override
  String get orderCashReceived => 'Cash received';

  @override
  String get orderCashReceivedDone => 'Recorded. The order is complete.';

  @override
  String get boostSponsored => 'Sponsored';

  @override
  String get homeFeatured => 'Featured';

  @override
  String get coinsTitle => 'Coins';

  @override
  String coinsCount(Object count) {
    return '$count coins';
  }

  @override
  String get coinsCardHelp => 'For boosts. Coins don\'t cash out.';

  @override
  String get coinsTopUp => 'Top up';

  @override
  String get coinsBoostListing => 'Boost a listing';

  @override
  String coinsMyBoosts(Object count) {
    return 'My boosts ($count)';
  }

  @override
  String get earningsTitle => 'Earnings';

  @override
  String earningsHelp(String amount) {
    return 'From referrals and sales. Withdraw to MoMo from $amount.';
  }

  @override
  String get earningsToCoins => 'Turn into coins';

  @override
  String get walletRecent => 'Recent';

  @override
  String get coinsEntryTopup => 'Top up';

  @override
  String get coinsEntryBoost => 'Boost';

  @override
  String get coinsEntryRefund => 'Unused boost days returned';

  @override
  String get coinsEntryConvert => 'From your earnings';

  @override
  String get coinsEntryBonus => 'Bonus from Mambanda';

  @override
  String get coinsEntryAdjust => 'Correction';

  @override
  String get earningsEntryConvert => 'Turned into coins';

  @override
  String get convertTitle => 'Turn earnings into coins';

  @override
  String convertHelp(String percent) {
    return 'You get $percent% more coins than buying them. This can\'t be undone, and coins don\'t cash out.';
  }

  @override
  String get convertAmount => 'Earnings to convert';

  @override
  String convertPreview(Object count) {
    return 'You get $count coins';
  }

  @override
  String convertSubmit(Object count) {
    return 'Turn into $count coins';
  }

  @override
  String convertDone(Object count) {
    return '+$count coins added';
  }

  @override
  String convertErrorMinimum(String amount) {
    return 'Enter at least $amount';
  }

  @override
  String get topUpTitle => 'Top up coins';

  @override
  String get topUpPick => 'Pick a pack. Bigger packs come with bonus coins.';

  @override
  String topUpBonus(Object count) {
    return '+$count bonus';
  }

  @override
  String get topUpPayWith => 'Pay with';

  @override
  String get topUpNumber => 'Number to charge';

  @override
  String topUpPay(String amount) {
    return 'Pay $amount';
  }

  @override
  String get topUpOrangeSoon => 'Soon';

  @override
  String get topUpApproveTitle => 'Approve on your phone';

  @override
  String topUpApproveBody(String method) {
    return 'Dial *126# or open the $method prompt and enter your PIN. We add the coins the moment the payment clears.';
  }

  @override
  String get topUpLeave =>
      'You can leave this screen: the coins arrive either way.';

  @override
  String topUpDone(Object count) {
    return '+$count coins';
  }

  @override
  String topUpReceipt(String receipt) {
    return 'Receipt $receipt is in your notifications.';
  }

  @override
  String get topUpSandbox => 'Test mode: no money was taken.';

  @override
  String get topUpFailed => 'The payment did not go through';

  @override
  String get topUpTryAgain => 'Try again';

  @override
  String get topUpBackToWallet => 'Back to wallet';

  @override
  String get topUpErrorNumber => 'Enter a valid MTN MoMo number';

  @override
  String get boostTitle => 'Boost a listing';

  @override
  String get boostChange => 'Change';

  @override
  String get boostPickListing => 'Choose one of your live listings';

  @override
  String get boostNoListings => 'You have no live listing to boost yet.';

  @override
  String get boostWhere => 'Where should it show?';

  @override
  String get boostKindTopSearch => 'Top of search';

  @override
  String get boostKindTopSearchDesc =>
      'First in results for its category and searches';

  @override
  String get boostKindHome => 'Home feature';

  @override
  String get boostKindHomeDesc => 'In the Featured row on the home screen';

  @override
  String get boostKindHighlight => 'Highlight';

  @override
  String get boostKindHighlightDesc =>
      'Lime border and badge wherever it appears';

  @override
  String boostPerDay(Object count) {
    return '$count coins/day';
  }

  @override
  String get boostHowLong => 'How long?';

  @override
  String boostDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get boostEstViews => 'Estimated extra views';

  @override
  String get boostShownTo => 'Shown to';

  @override
  String boostShownToCity(String city) {
    return 'Buyers in $city';
  }

  @override
  String get boostShownToAll => 'Buyers everywhere';

  @override
  String get boostCoinsAfter => 'Your coins after';

  @override
  String boostShortBy(Object count) {
    return 'short by $count';
  }

  @override
  String get boostFinePrint =>
      'Boosted listings carry a small \"Sponsored\" tag. If the listing is removed or rejected, unused days come back as coins.';

  @override
  String boostBuy(Object count) {
    return 'Boost for $count coins';
  }

  @override
  String boostNeedTopUp(Object count) {
    return 'Need $count coins · Top up';
  }

  @override
  String get boostExtends => 'Already boosted: this adds days to it.';

  @override
  String get boostResultsTitle => 'Boost results';

  @override
  String get boostStateLive => 'Live';

  @override
  String get boostStatePaused => 'Paused · days kept';

  @override
  String get boostStateEnded => 'Ended';

  @override
  String boostDayOf(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String boostEndsOn(String date) {
    return 'ends $date';
  }

  @override
  String get boostStatViews => 'Views';

  @override
  String get boostStatChats => 'Chats';

  @override
  String get boostStatOrders => 'Orders';

  @override
  String boostVsUsual(String times) {
    return '$times× usual';
  }

  @override
  String get boostViewsPerDay => 'Views per day';

  @override
  String get boostViewsNote =>
      'Lime = boosted days. Views are real people only; bots are not counted.';

  @override
  String get boostPause => 'Pause';

  @override
  String get boostResume => 'Resume';

  @override
  String get boostExtend => 'Extend';

  @override
  String get boostExtendTitle => 'Add days';

  @override
  String boostRefunded(Object count) {
    return '$count coins refunded';
  }

  @override
  String get boostUnavailable => 'Boosts are not available yet.';

  @override
  String get boostListingInactive =>
      'Only a listing that is live can be boosted.';

  @override
  String get boostEnded => 'This boost has ended.';

  @override
  String get boostNone =>
      'No boosts yet. Boost a listing to show it to more buyers.';

  @override
  String get sellerDashBoost => 'Boost';

  @override
  String get addrPickTitle => 'Choose a place';

  @override
  String get addrPickToTitle => 'Where should it go?';

  @override
  String get addrPickFromTitle => 'Where is it now?';

  @override
  String get addrSearchHint => 'Quarter, street or landmark';

  @override
  String get addrUseMyLocation => 'Use my location';

  @override
  String get addrLocating => 'Finding you…';

  @override
  String get addrLocationFailed =>
      'Couldn\'t get your location. Search for the place instead.';

  @override
  String get addrSaved => 'Saved addresses';

  @override
  String get addrNoResults =>
      'Nothing found. Try another spelling or a landmark nearby.';

  @override
  String addrSuggest(String name) {
    return 'Not listed? Suggest “$name”';
  }

  @override
  String get addrSuggested => 'Thanks. We\'ll add it after a quick check.';

  @override
  String get addrMovePin => 'Move the map to put the pin on the door';

  @override
  String get addrFinding => 'Finding the place…';

  @override
  String get addrStreet => 'Street (optional)';

  @override
  String get addrDetails => 'Directions for the rider';

  @override
  String get addrDetailsHint => 'Behind the Total station, blue gate';

  @override
  String get addrSaveAs => 'Save as';

  @override
  String get addrHome => 'Home';

  @override
  String get addrWork => 'Work';

  @override
  String get addrShop => 'Shop';

  @override
  String get addrDontSave => 'Don\'t save';

  @override
  String get addrUseThis => 'Use this place';

  @override
  String get addrChange => 'Change';

  @override
  String get addrBookTitle => 'My addresses';

  @override
  String get addrBookSubtitle => 'Home, work and other places you send to';

  @override
  String get addrAdd => 'Add an address';

  @override
  String get addrEmpty =>
      'No saved addresses yet. Save Home or Work and delivery prices show in one tap.';

  @override
  String get addrDefault => 'Default';

  @override
  String get addrMakeDefault => 'Make default';

  @override
  String get addrEdit => 'Edit';

  @override
  String get addrDelete => 'Delete';

  @override
  String get addrDeleteConfirm => 'Delete this address?';

  @override
  String get addrCancel => 'Cancel';

  @override
  String get addrSaveFailed => 'Couldn\'t save the address. Try again.';

  @override
  String get addrShopPickupTitle => 'Shop pickup address';

  @override
  String get addrShopPickupHint => 'Where riders collect your orders';

  @override
  String get addrShopPickupNotSet => 'Not set: buyers only see your city';

  @override
  String get addrShopPickupSaved => 'Pickup address saved';

  @override
  String get addrOffline => 'The map needs a connection. You can still search.';

  @override
  String shipFromShop(String place) {
    return 'Seller\'s shop · $place';
  }

  @override
  String get shipFromSeller => 'From the seller';

  @override
  String get shipChooseTo => 'Choose where it goes';

  @override
  String get shipChooseFrom => 'Choose where it is';

  @override
  String get shipOptionsTitle => 'Ways to send it';

  @override
  String get shipOptionsIntro =>
      'Prices are paid on delivery. The time is a promise from the carrier.';

  @override
  String get shipBadgeRecommended => 'Recommended';

  @override
  String get shipBadgeCheapest => 'Cheapest';

  @override
  String get shipBadgeFastest => 'Fastest';

  @override
  String get shipBadgeSellerCourier => 'Seller\'s courier';

  @override
  String shipDiscountLine(String label, String amount) {
    return '$label: −$amount';
  }

  @override
  String shipItemLine(String item, String size) {
    return '$item · $size';
  }

  @override
  String get shipEditItem => 'Change item or size';

  @override
  String get shipManualOption => 'Ask the desk for a price';

  @override
  String get shipNoPriceYet =>
      'No instant price for this route yet. The desk replies in the chat, usually within the hour.';

  @override
  String get shipReceiverTitle => 'Who receives it';

  @override
  String get shipReceiverNameLabel => 'Receiver\'s name';

  @override
  String get shipReceiverPhoneLabel => 'Receiver\'s phone';

  @override
  String get shipRiderDirectionsLabel => 'Directions for the rider';

  @override
  String get shipRiderDirectionsHint =>
      'Optional: gate colour, floor, a landmark nearby';

  @override
  String get shipSenderTitle => 'Who hands it over';

  @override
  String get shipSellerContactTitle => 'Seller\'s contact (optional)';

  @override
  String get shipPickupDirectionsLabel => 'Directions at pickup';

  @override
  String get shipPickupDirectionsHint =>
      'Optional: shop name, stall number, a landmark';

  @override
  String get shipDeliverTo => 'Delivering to';

  @override
  String get shipPickUpFrom => 'Picking up from';

  @override
  String get createPhotoTapToEdit =>
      'Tap a photo to crop, rotate or adjust it.';

  @override
  String get createPhotoEdit => 'Edit photo';

  @override
  String get createPhotoEditLoadFailed =>
      'Could not open this photo for editing.';

  @override
  String get createPhotoEditHint =>
      'Tap a photo to edit it. Hold and drag to reorder; the first one is the cover.';

  @override
  String get createPreview => 'Preview';

  @override
  String get createPreviewNote => 'This is how buyers will see your listing.';

  @override
  String get createPreviewBack => 'Back to edit';

  @override
  String get createPreviewPublish => 'Publish';

  @override
  String get createShowExample => 'Show me a good example';

  @override
  String get exampleTitle => 'A good listing';

  @override
  String exampleIntro(String category) {
    return 'What a strong listing in $category looks like, next to yours.';
  }

  @override
  String get exampleIntroGeneric =>
      'What a strong listing looks like, next to yours.';

  @override
  String get exampleGood => 'Example';

  @override
  String get exampleYours => 'Your draft';

  @override
  String get exampleNotYet => 'Not filled in yet';

  @override
  String get examplePrice => 'Price';

  @override
  String get photoEditorCrop => 'Crop & rotate';

  @override
  String get photoEditorAdjust => 'Brightness & contrast';

  @override
  String get photoEditorAi => 'AI editing';

  @override
  String get photoEditorRemoveBg => 'Remove background';

  @override
  String get photoEditorEnhance => 'Enhance';

  @override
  String get photoEditorComingSoon => 'Coming soon';

  @override
  String get photoEditorDone => 'Use photo';

  @override
  String get photoEditorFailed => 'Could not save the edited photo.';

  @override
  String get shipPayTitle => 'What you\'ll pay';

  @override
  String get shipPayItem => 'Item';

  @override
  String get shipPayDelivery => 'Delivery';

  @override
  String get shipPayItemAgreed => 'As agreed with the seller';

  @override
  String get shipPayTotalDoor => 'Total at your door';

  @override
  String get shipPayDoorNote =>
      'Cash or MoMo to the rider when it arrives. Nothing to pay before.';

  @override
  String get shipPayDoorNoteAgreed =>
      'At your door you pay the rider the delivery plus the item price you agreed with the seller. Nothing to pay before.';

  @override
  String get shipPayDeliveryLater =>
      'The desk confirms the delivery price in the chat. You still pay the item and the delivery together at your door.';

  @override
  String get shipWhenTitle => 'When you pay';

  @override
  String get shipWhenNow => 'Now: nothing to pay';

  @override
  String get shipWhenPickup => 'Pickup: the rider collects it from the seller';

  @override
  String shipWhenDoor(String amount) {
    return 'At your door: you pay $amount and check the item';
  }

  @override
  String get shipWhenDoorAgreed =>
      'At your door: you pay the delivery and the item, then check it';

  @override
  String shipConfirmPayDoor(String amount) {
    return 'Confirm · pay $amount at the door';
  }

  @override
  String get photoEditorApplyCrop => 'Crop';

  @override
  String get photoEditorRotateLeft => 'Rotate left';

  @override
  String get photoEditorRotateRight => 'Rotate right';

  @override
  String get photoEditorAspectFree => 'Free';

  @override
  String get photoEditorAspectSquare => 'Square';

  @override
  String get photoEditorReset => 'Reset';

  @override
  String get photoEditorBrightness => 'Brightness';

  @override
  String get photoEditorContrast => 'Contrast';

  @override
  String get exampleCoverCaption =>
      'Cover photo: one item, centred, plain light background, daylight.';

  @override
  String get shipPayItemDirect => 'Paid to the seller directly';

  @override
  String get shipPayCashFee => 'Cash handling';

  @override
  String get shipPayDirectNote =>
      'The rider collects only the delivery. Pay the seller as you agreed with them. Mambanda can\'t refund money paid outside the app.';

  @override
  String shipWhenDoorDeliveryOnly(String amount) {
    return 'At your door: you pay $amount for the delivery';
  }

  @override
  String get shipWayTitle => 'How do you want to pay for the item?';

  @override
  String get shipWayDoor => 'At the door';

  @override
  String get shipWayDoorBody =>
      'Cash or MoMo to the rider. Mambanda pays the seller after.';

  @override
  String get shipWayDirect => 'I pay the seller directly';

  @override
  String get shipWayDirectBody =>
      'The rider collects only the delivery. Mambanda can\'t refund money paid outside the app.';

  @override
  String get payModeTitle => 'Get paid for deliveries';

  @override
  String get payModeHint => 'How buyers pay for items a rider brings them';

  @override
  String get payModeNotSet => 'Not set: buyers pay you directly';

  @override
  String get payModeSelfShort => 'Buyers pay you directly';

  @override
  String payModeCollectsTo(String number) {
    return 'Mambanda collects for you · paid to $number';
  }

  @override
  String get payModeIntro =>
      'Buyers far away can only order from you if they know how to pay. Choose how you get your money when a rider delivers your product.';

  @override
  String get payModeCollect => 'Mambanda collects for me';

  @override
  String get payModeCollectBody =>
      'The rider collects the item price at the buyer\'s door. Mambanda sends it to your mobile money within 24 hours of delivery.';

  @override
  String get payModeRecommended => 'Recommended';

  @override
  String get payModeSelf => 'I\'ll arrange payment myself';

  @override
  String get payModeSelfBody =>
      'Buyers pay you directly, before or at pickup. The rider collects only the delivery. Fewer buyers will order.';

  @override
  String get payModeNumberLabel => 'MTN MoMo or Orange Money number';

  @override
  String get payModeNumberHelp =>
      'Where Mambanda sends the money it collects for you';

  @override
  String get payModeNumberKeep => 'Leave empty to keep this number';

  @override
  String get payModeNameLabel => 'Name on the account (optional)';

  @override
  String get payModeNumberRequired => 'Enter the number Mambanda should pay';

  @override
  String get payModeNumberInvalid =>
      'That isn\'t an MTN or Orange mobile number';

  @override
  String get payModeSave => 'Save';

  @override
  String get payModeSaved => 'Payment settings saved';

  @override
  String get payModeNudge =>
      'Let Mambanda collect for you so buyers can pay at the door';

  @override
  String get sellerDeliveriesTitle => 'Delivery orders';

  @override
  String get sellerDeliveriesHint =>
      'Pickup codes and your money for each delivery';

  @override
  String get sellerDeliveriesEmpty =>
      'No deliveries from your shop yet. When a buyer books one, it appears here with its pickup code.';

  @override
  String get sellerDeliveryDoorChip => '💵 Buyer pays at the door';

  @override
  String get sellerDeliveryDirectChip => '🤝 Buyer pays you directly';

  @override
  String get sellerDeliveryCodeLabel =>
      'Hand the item only to the rider who shows this code';

  @override
  String get sellerDeliveryItem => 'Item price';

  @override
  String get sellerDeliveryFee => 'Mambanda fee';

  @override
  String get sellerDeliveryYouGet => 'You receive';

  @override
  String get sellerDeliveryAfter => 'Paid within 24 h of delivery';

  @override
  String get sellerDeliveryDue => 'Delivered: payment on its way';

  @override
  String get sellerDeliveryPaid => 'Paid';

  @override
  String get sellerDeliveryCancelled => 'Not delivered: nothing is owed';

  @override
  String sellerDeliveryTo(String number) {
    return 'to $number';
  }

  @override
  String get sellerDeliveryNoCash => 'Don\'t take money from the rider.';

  @override
  String get sellerDeliveryDirectNote =>
      'The buyer pays you directly. Make sure you\'re paid before you hand it over.';

  @override
  String get exampleFeed => 'In the feed';

  @override
  String get exampleNoCover => 'No cover photo yet';

  @override
  String get subLoadError => 'Couldn\'t load the plans';

  @override
  String get subUnavailableTitle => 'Paid plans are coming soon';

  @override
  String subUnavailableBody(int count) {
    return 'You can keep selling with up to $count active listings for free.';
  }

  @override
  String get subContinue => 'Continue';

  @override
  String get subContinueFree => 'Continue with the free plan';

  @override
  String get subMonthly => 'Monthly';

  @override
  String get subYearly => 'Yearly';

  @override
  String subPricePerMonth(String price) {
    return '$price / month';
  }

  @override
  String subPerYear(String price) {
    return '$price a year, paid once';
  }

  @override
  String subListingsUpTo(int count) {
    return 'Up to $count active listings';
  }

  @override
  String get subListingsUnlimited => 'Unlimited active listings';

  @override
  String subFreeAllowance(int count, int active) {
    return 'Without a plan: up to $count active listings. You have $active now.';
  }

  @override
  String subCurrentPlan(String plan, String date) {
    return '$plan until $date';
  }

  @override
  String get subCurrentHint =>
      'Paying for the same plan adds time. Another plan replaces it from today.';

  @override
  String subPay(String price) {
    return 'Pay $price with MTN MoMo';
  }

  @override
  String get subApproveBody =>
      'Dial *126# or open the MTN MoMo prompt and enter your PIN. Your plan starts the moment the payment clears.';

  @override
  String subPayOrange(String price) {
    return 'Pay $price with Orange Money';
  }

  @override
  String get subApproveBodyOrange =>
      'Approve the Orange Money prompt on your phone with your PIN (or dial #150# and confirm the waiting payment). Your plan starts the moment the payment clears.';

  @override
  String get subLeave =>
      'You can leave this screen: the plan starts either way, and you\'ll get a notification.';

  @override
  String subDoneTitle(String plan) {
    return '$plan is on';
  }

  @override
  String subDoneUntil(String date) {
    return 'Runs until $date.';
  }

  @override
  String get subInProgress =>
      'A plan payment is already waiting for your approval on your phone.';

  @override
  String get subUnavailableNow =>
      'Paid plans are not available right now. Try again later.';
}
