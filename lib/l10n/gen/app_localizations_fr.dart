// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get language => 'Langue';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get languageSystemSubtitle => 'Suivre la langue de l\'appareil';

  @override
  String get navHome => 'Accueil';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navPublish => 'Publier';

  @override
  String get navMessages => 'Messages';

  @override
  String get navAccount => 'Compte';

  @override
  String get accountTitle => 'Mon compte';

  @override
  String get emailNotConfirmed => 'E-mail non confirmé';

  @override
  String get emailNotConfirmedBody =>
      'Confirmez votre adresse pour sécuriser votre compte.';

  @override
  String get resend => 'Renvoyer';

  @override
  String get confirmationEmailSent => 'E-mail de confirmation envoyé.';

  @override
  String planLabel(Object plan) {
    return 'Formule : $plan';
  }

  @override
  String get freePlan => 'Formule gratuite';

  @override
  String listingsUnlimited(int count) {
    return '$count active(s) · annonces illimitées';
  }

  @override
  String listingsUsed(int count, int limit) {
    return '$count sur $limit annonces utilisées';
  }

  @override
  String get sellerProgress => 'Votre activité';

  @override
  String get listingsPublished => 'Annonces publiées';

  @override
  String get statTotalEarnings => 'Gains totaux';

  @override
  String get statActiveListings => 'Annonces actives';

  @override
  String get statMessages => 'Messages';

  @override
  String get changePlan => 'Changer de formule';

  @override
  String get businessDashboard => 'Tableau de bord entreprise';

  @override
  String get sellerSpace => 'Espace vendeur';

  @override
  String get sellerSpaceSubtitle =>
      'Ce que vous avez publié, et ce que cela a rapporté';

  @override
  String get changePassword => 'Modifier le mot de passe';

  @override
  String get settingsPrivacy => 'Paramètres & confidentialité';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get logOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get logOutConfirmBody =>
      'Vous devrez vous reconnecter pour publier, acheter ou envoyer un message.';

  @override
  String get logOutConfirmCancel => 'Rester connecté';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get welcomeTitle => 'Votre marché.';

  @override
  String get welcomeSubtitle =>
      'Tout ce qu’il vous faut, juste à côté de chez vous.';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get logIn => 'Se connecter';

  @override
  String get loginTitle => 'Bon retour';

  @override
  String get loginSubtitle =>
      'Connectez-vous pour gérer vos annonces et messages';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get forgotPasswordQuestion => 'Mot de passe oublié ?';

  @override
  String get signIn => 'Se connecter';

  @override
  String get orDivider => 'OU';

  @override
  String get noAccountYet => 'Pas encore de compte ?';

  @override
  String get signUpLink => 'Créer un compte';

  @override
  String get invalidEmail => 'Adresse e-mail invalide';

  @override
  String get passwordMin6 => '6 caractères minimum';

  @override
  String get signInFailed => 'Connexion impossible. Réessayez.';

  @override
  String get googleSignInFailed => 'Impossible de lancer la connexion Google.';

  @override
  String get signUpTitle => 'Créer un compte';

  @override
  String get joinMambanda => 'Rejoignez Mambanda Market';

  @override
  String get fullName => 'Nom complet';

  @override
  String get enterName => 'Entrez votre nom';

  @override
  String get passwordMin8 => '8 caractères minimum';

  @override
  String get confirmEmailTitle => 'Confirmez votre e-mail';

  @override
  String confirmEmailBody(Object email) {
    return 'Nous avons envoyé un lien de confirmation à $email. Ouvrez-le, puis connectez-vous pour finaliser votre compte.';
  }

  @override
  String get resendEmail => 'Renvoyer l\'e-mail';

  @override
  String get sending => 'Envoi…';

  @override
  String get goToLogin => 'Aller à la connexion';

  @override
  String get signUpRateLimited =>
      'Trop d\'e-mails d\'inscription pour le moment. Réessayez plus tard.';

  @override
  String get signUpFailed => 'Création du compte impossible. Réessayez.';

  @override
  String get confirmationResent => 'E-mail de confirmation renvoyé.';

  @override
  String get resendRateLimited =>
      'Veuillez patienter avant de demander un nouvel e-mail.';

  @override
  String get resetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get forgotPasswordHeading => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordBody =>
      'Entrez votre adresse e-mail et nous vous enverrons un lien pour en définir un nouveau.';

  @override
  String get sendLink => 'Envoyer le lien';

  @override
  String get checkEmailTitle => 'Consultez votre e-mail';

  @override
  String checkEmailBody(Object email) {
    return 'Si un compte existe pour $email, nous avons envoyé un lien pour réinitialiser votre mot de passe. Le lien expire après un court instant.';
  }

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get useAnotherEmail => 'Utiliser une autre adresse';

  @override
  String get sendFailed => 'Envoi impossible. Réessayez.';

  @override
  String get tooManyAttempts =>
      'Trop de tentatives pour le moment. Réessayez sous peu.';

  @override
  String get newPasswordTitle => 'Nouveau mot de passe';

  @override
  String get chooseNewPassword => 'Choisissez un nouveau mot de passe';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmez le mot de passe';

  @override
  String get passwordsDontMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get updateButton => 'Mettre à jour';

  @override
  String get passwordUpdated => 'Mot de passe mis à jour.';

  @override
  String get updateFailed => 'Mise à jour impossible.';

  @override
  String get resetLinkExpired =>
      'Ce lien de réinitialisation a expiré. Demandez-en un nouveau.';

  @override
  String searchHintRegion(Object location) {
    return 'Rechercher à $location';
  }

  @override
  String get forYou => 'Pour vous';

  @override
  String galleryTitle(Object category) {
    return 'Galerie ($category)';
  }

  @override
  String get recommendedForYou => 'Recommandé pour vous';

  @override
  String get wholeRegion => 'toute la région';

  @override
  String regionWithRadius(Object city, int radius) {
    return '$city (+$radius km)';
  }

  @override
  String nothingFoundFor(Object query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String noListingsIn(Object category) {
    return 'Aucune annonce dans « $category »';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get connectionError =>
      'Impossible de joindre la marketplace. Vérifiez votre connexion.';

  @override
  String get offlineChangeNotSaved =>
      'Vous êtes hors ligne : rien n\'a été modifié. Réessayez une fois connecté.';

  @override
  String get savedCopyNote =>
      'Vous êtes hors ligne. Affichage des données enregistrées sur cet appareil.';

  @override
  String get savedCopyServerNote =>
      'Actualisation impossible pour le moment. Affichage des données enregistrées sur cet appareil.';

  @override
  String get savedCopyActionsOff =>
      'Connectez-vous à Internet pour payer, confirmer ou annuler.';

  @override
  String get listingGone => 'Cette annonce n\'est plus disponible.';

  @override
  String get errorTimeout =>
      'La marketplace met trop de temps à répondre. Veuillez réessayer.';

  @override
  String get errorServer =>
      'La marketplace rencontre un problème. Réessayez dans un instant.';

  @override
  String get errorBadResponse =>
      'Réponse inattendue. Si vous êtes sur un Wi-Fi public, vous devez peut-être d\'abord vous y connecter.';

  @override
  String get errorUnexpected =>
      'Un problème est survenu lors du chargement. Veuillez réessayer.';

  @override
  String errorReference(String ref) {
    return 'Réf. : $ref';
  }

  @override
  String get favoriteSignInRequired =>
      'Connectez-vous pour enregistrer des annonces.';

  @override
  String get favoriteUpdateFailed => 'Impossible de mettre à jour vos favoris.';

  @override
  String get favoritesTitle => 'Mes favoris';

  @override
  String get signInToSeeFavorites => 'Connectez-vous pour voir vos favoris.';

  @override
  String get noFavoritesYet => 'Aucun favori pour le moment.';

  @override
  String get favoritesOtherCategory => 'Autres';

  @override
  String get messagesTitle => 'Messages & discussions';

  @override
  String get noChatsYet => 'Aucune discussion active pour le moment.';

  @override
  String get signInToSeeMessages => 'Connectez-vous pour voir vos messages.';

  @override
  String get couldNotLoadMessages => 'Impossible de charger vos messages.';

  @override
  String get messagesSearchHint => 'Rechercher des messages';

  @override
  String get messagesFilterAll => 'Tous';

  @override
  String get messagesFilterUnread => 'Non lus';

  @override
  String get messagesNoUnread => 'Rien de non lu.';

  @override
  String get messagesNoMatches =>
      'Aucune discussion ne correspond à votre recherche.';

  @override
  String get chatUnknownUser => 'Utilisateur';

  @override
  String get chatUnknownListing => 'Annonce';

  @override
  String get timeJustNow => 'à l’instant';

  @override
  String timeMinutesShort(Object count) {
    return '$count min';
  }

  @override
  String timeHoursShort(Object count) {
    return '$count h';
  }

  @override
  String timeDaysShort(Object count) {
    return '$count j';
  }

  @override
  String get bizDashTitle => 'Tableau de bord de la boutique';

  @override
  String get bizDashGoToHomeFeed => 'Aller au fil d\'accueil';

  @override
  String get bizDashAddNewItem => 'Ajouter un article';

  @override
  String get bizDashPerformanceOverview => 'Aperçu des performances';

  @override
  String bizDashActiveListings(Object count) {
    return 'Annonces actives ($count)';
  }

  @override
  String get bizDashFilterAll => 'Tous';

  @override
  String get bizDashFilterInStock => 'En stock';

  @override
  String get bizDashFilterOutOfStock => 'En rupture de stock';

  @override
  String get bizDashTryAgain => 'Réessayer';

  @override
  String get bizDashSignInPrompt => 'Connectez-vous pour gérer votre boutique.';

  @override
  String get bizDashLoadError =>
      'Impossible de charger votre inventaire. Vérifiez votre connexion.';

  @override
  String get bizDashNoItems =>
      'Aucun article dans votre inventaire pour le moment.';

  @override
  String bizDashNoMatch(Object filter) {
    return 'Rien ne correspond à « $filter ».';
  }

  @override
  String get bizDashYourStore => 'Votre boutique';

  @override
  String get bizDashSetupStorefront => 'Configurez votre vitrine';

  @override
  String get bizDashVerifiedMerchant => 'Marchand vérifié • ';

  @override
  String bizDashReviewsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '$count avis',
    );
    return '$_temp0';
  }

  @override
  String get bizDashGoToHomeMarketplace => 'Aller à la place de marché';

  @override
  String get bizDashEditStore => 'Modifier la boutique';

  @override
  String get bizDashTotalRevenue => 'Revenu total';

  @override
  String get bizDashItemsSold => 'Articles vendus';

  @override
  String bizDashUnitsCount(Object count) {
    return '$count unités';
  }

  @override
  String get bizDashStoreVisits => 'Visites de la boutique';

  @override
  String get bizDashInquiries => 'Demandes';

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
  String get bizDashGeneralCategory => 'Général';

  @override
  String bizDashQty(Object count) {
    return '• Qté : $count';
  }

  @override
  String get bizDashGuarantee => 'Garantie';

  @override
  String get bizDashEditItem => 'Modifier l\'article';

  @override
  String get bizDashDeleteItem => 'Supprimer l\'article';

  @override
  String get bizDashDeleteTitle => 'Supprimer l\'annonce';

  @override
  String bizDashDeleteConfirm(Object title) {
    return 'Voulez-vous vraiment supprimer « $title » ?';
  }

  @override
  String get bizDashCancel => 'Annuler';

  @override
  String get bizDashDelete => 'Supprimer';

  @override
  String get bizDashListingCreated => 'Annonce créée avec succès !';

  @override
  String get bizDashItemUpdated => 'Article mis à jour avec succès !';

  @override
  String get bizDashItemDeleted => 'Article supprimé avec succès';

  @override
  String get chatDefaultUser => 'Utilisateur';

  @override
  String get chatDefaultListing => 'Annonce';

  @override
  String get chatLoadError => 'Impossible de charger cette conversation.';

  @override
  String get chatTryAgain => 'Réessayer';

  @override
  String get chatEmpty => 'Dites bonjour pour démarrer la conversation.';

  @override
  String get chatInputHint => 'Écrire un message…';

  @override
  String get chatAttach => 'Joindre';

  @override
  String get chatShipAction => 'Expédier';

  @override
  String get chatShipPrompt => 'Faites-le-moi expédier';

  @override
  String get chatShipPromptGeneric => 'Demander une expédition';

  @override
  String get chatShipDismiss => 'Pas maintenant';

  @override
  String get chatAttachPhoto => 'Galerie photo';

  @override
  String get chatAttachCamera => 'Prendre une photo';

  @override
  String get chatAttachDocument => 'Document';

  @override
  String get chatAttachCancel => 'Annuler';

  @override
  String get chatSendFailed => 'Non envoyé. Appuyez pour réessayer.';

  @override
  String get chatUploadFailed => 'Impossible d\'envoyer ce fichier.';

  @override
  String chatFileTooLarge(int limit) {
    return 'Les fichiers doivent faire moins de $limit Mo.';
  }

  @override
  String get chatOpenFailed => 'Impossible d\'ouvrir ce fichier.';

  @override
  String get chatAttachmentLabel => 'Pièce jointe';

  @override
  String get createEditItem => 'Modifier l\'article';

  @override
  String get createAddNewItem => 'Ajouter un article';

  @override
  String get createProductImages => 'Images du produit';

  @override
  String get createAddMedia => 'Ajouter un média';

  @override
  String get createTakePhotoWithCamera => 'Prendre une photo';

  @override
  String get createChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get createSelectCategory => 'Sélectionner une catégorie';

  @override
  String get createLoading => 'Chargement…';

  @override
  String get createPleaseChooseCategory => 'Veuillez choisir une catégorie';

  @override
  String get createPleaseChooseACategory => 'Veuillez choisir une catégorie.';

  @override
  String get categoryPickerTitle => 'Choisir une catégorie';

  @override
  String get categoryPickerSearch => 'Rechercher une catégorie';

  @override
  String categoryPickerAllIn(Object name) {
    return 'Tout dans $name';
  }

  @override
  String categoryPickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sous-catégories',
      one: '1 sous-catégorie',
    );
    return '$_temp0';
  }

  @override
  String get categoryPickerNoMatch => 'Aucune catégorie ne correspond.';

  @override
  String get createListingLocation => 'Localisation';

  @override
  String get createListingLocationHint => 'ex. Akwa, Douala';

  @override
  String get createListingLocationHelp =>
      'Où les acheteurs peuvent vous rencontrer ou récupérer l\'article.';

  @override
  String get createListingLocationTooLong =>
      'La localisation est trop longue (120 caractères max).';

  @override
  String get createListingTitle => 'Titre de l\'annonce';

  @override
  String get createPleaseEnterTitle => 'Veuillez saisir un titre';

  @override
  String get createDescription => 'Description';

  @override
  String get createDescriptionHint =>
      'Ce que c\'est, son état, ce qui est inclus.';

  @override
  String get createDescriptionOptional =>
      'Facultatif, mais les articles décrits se vendent plus vite.';

  @override
  String get createPriceLabel => 'Prix (FCFA)';

  @override
  String get createEnterPrice => 'Saisir le prix';

  @override
  String get createInvalidPrice => 'Prix invalide';

  @override
  String get createQuantity => 'Quantité';

  @override
  String get createEnterQuantity => 'Saisir la quantité';

  @override
  String get createMinQuantity => 'Min 1';

  @override
  String get createCondition => 'État';

  @override
  String get createConditionNew => 'Neuf';

  @override
  String get createConditionLikeNew => 'Comme neuf';

  @override
  String get createConditionUsed => 'Occasion';

  @override
  String get createConditionRefurbished => 'Reconditionné';

  @override
  String get createIncludesGuarantee => 'Inclut une garantie';

  @override
  String get createSaveChanges => 'Enregistrer les modifications';

  @override
  String get createPublishItem => 'Publier l\'article';

  @override
  String get createListingLimitReached => 'Limite d\'annonces atteinte';

  @override
  String get createNotNow => 'Pas maintenant';

  @override
  String get createUpgradePlan => 'Améliorer l\'offre';

  @override
  String get createSelectAtLeastOneImage =>
      'Veuillez sélectionner au moins une image.';

  @override
  String get createListingPublished => 'Annonce publiée.';

  @override
  String get createListingUpdated => 'Modifications enregistrées.';

  @override
  String get createCouldNotSaveChanges =>
      'Impossible d\'enregistrer vos modifications. Vérifiez votre connexion.';

  @override
  String get createCouldNotLoadImages =>
      'Impossible de charger les photos de cet article ; elles ne peuvent pas être modifiées ici.';

  @override
  String get createSignInToPublish =>
      'Veuillez vous connecter pour publier une annonce.';

  @override
  String get createCouldNotPublish =>
      'Publication impossible. Vérifiez votre connexion.';

  @override
  String get createCouldNotLoadCategories =>
      'Impossible de charger les catégories.';

  @override
  String createFailedToCapturePhoto(Object error) {
    return 'Échec de la capture de la photo : $error';
  }

  @override
  String createFailedToPickImages(Object error) {
    return 'Échec de la sélection des images : $error';
  }

  @override
  String get detailSignInToSave =>
      'Connectez-vous pour enregistrer des articles.';

  @override
  String get detailSignInToMessage =>
      'Connectez-vous pour contacter le vendeur.';

  @override
  String get referralTitle => 'Code de parrainage';

  @override
  String get referralSkip => 'Passer';

  @override
  String get referralSkipForNow => 'Passer pour l’instant';

  @override
  String get detailSoldBy => 'Vendu par';

  @override
  String get verifiedBadge => 'Vérifié';

  @override
  String get avatarFromGallery => 'Choisir dans la galerie';

  @override
  String get avatarFromCamera => 'Prendre une photo';

  @override
  String get avatarCancel => 'Annuler';

  @override
  String get avatarUploadFailed =>
      'Impossible de mettre à jour votre photo. Réessayez.';

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get editProfileSave => 'Enregistrer';

  @override
  String get editProfileSaved => 'Profil mis à jour.';

  @override
  String get editProfileFailed =>
      'Impossible d\'enregistrer votre profil. Réessayez.';

  @override
  String get editProfilePhone => 'Numéro de téléphone';

  @override
  String get editProfilePhoneHelper =>
      'Visible uniquement par les entreprises chez qui vous commandez.';

  @override
  String get editProfileCity => 'Ville';

  @override
  String get editProfileBio => 'À propos de vous';

  @override
  String get accountEditProfile => 'Modifier le profil';

  @override
  String get profileFallbackName => 'Profil';

  @override
  String get profileLoadFailed => 'Impossible de charger ce profil.';

  @override
  String get profileRetry => 'Réessayer';

  @override
  String get profileRoleBuyer => 'Acheteur';

  @override
  String get profileRoleSeller => 'Vendeur';

  @override
  String get profileRoleCompany => 'Entreprise';

  @override
  String profileRatingCount(int count) {
    return '($count avis)';
  }

  @override
  String profileShopTitle(int count) {
    return 'Boutique ($count)';
  }

  @override
  String get profileShopEmpty => 'Aucune annonce pour le moment.';

  @override
  String get profileViewSeller => 'Voir le vendeur';

  @override
  String get referralContinue => 'Continuer';

  @override
  String get referralBodyLater =>
      'Saisissez le code de l’ami qui vous a invité. Il ne peut être utilisé qu’une fois.';

  @override
  String get inviteEnterFriendsCode => 'Invité par un ami ? Saisissez son code';

  @override
  String get inviteFriendsCodeSaved => 'Merci ! Votre ami a été crédité.';

  @override
  String get referralHeading => 'Vous avez un code de parrainage ?';

  @override
  String get referralBody =>
      'Si un ami vous a invité, saisissez son code ci-dessous. Vous pouvez passer cette étape et l’ajouter plus tard depuis Inviter des amis.';

  @override
  String get referralCodeOptional => 'Code de parrainage (facultatif)';

  @override
  String get referralCodeHint => 'Saisir le code';

  @override
  String get inviteFriends => 'Inviter des amis';

  @override
  String get inviteTitle => 'Inviter des amis';

  @override
  String get inviteYourCode => 'Votre code';

  @override
  String get inviteExplainer =>
      'Partagez votre lien. Dès qu\'un ami s\'inscrit avec, le parrainage compte.';

  @override
  String get inviteCopy => 'Copier';

  @override
  String get inviteCopied => 'Code copié.';

  @override
  String get inviteShare => 'Partager';

  @override
  String inviteShareText(String code, String link) {
    return 'Rejoins-moi sur Mambanda Market. Mon code $code est déjà dans ce lien : $link';
  }

  @override
  String get inviteInvited => 'Invités';

  @override
  String get inviteQualified => 'Inscrits';

  @override
  String get inviteRewarded => 'Payés';

  @override
  String get inviteNoneYet => 'Aucune invitation pour l’instant.';

  @override
  String get inviteLoadError => 'Impossible de charger vos parrainages.';

  @override
  String referralInvitedBy(String name) {
    return 'Invité par $name';
  }

  @override
  String get inviteReferredBy => 'Vous avez rejoint grâce au code d’un ami.';

  @override
  String inviteMilestone(Object amount, Object count) {
    return 'Bonus : $amount quand vous atteignez $count parrainages.';
  }

  @override
  String inviteCommission(Object percent) {
    return 'En plus, $percent % de chaque paiement d\'abonnement de vos amis.';
  }

  @override
  String inviteCommissionMonths(Object percent, Object months) {
    return 'En plus, $percent % des paiements d\'abonnement de vos amis pendant leurs $months premiers mois.';
  }

  @override
  String get inviteEarnedTotal => 'Gagné';

  @override
  String get inviteHistory => 'Vos parrainages';

  @override
  String inviteJoinedOn(Object date) {
    return 'Inscrit le $date';
  }

  @override
  String get inviteSomeone => 'Un ami';

  @override
  String get inviteUnpaid => 'Pas encore payé';

  @override
  String get safetyNoticeTitle => 'Sécurité et paiement';

  @override
  String get safetyNoticeIntro =>
      'Pour une transaction en toute sécurité, respectez les règles suivantes :';

  @override
  String get safetyOnSiteTitle => 'Transaction sur place';

  @override
  String get safetyOnSiteBody =>
      'Le paiement et la vérification de l’article se font sur place, au moment de la livraison.';

  @override
  String get safetySecureLocationTitle => 'Rendez-vous dans un lieu sûr';

  @override
  String get safetySecureLocationBody =>
      'Donnez toujours rendez-vous dans un endroit public, éclairé et sécurisé.';

  @override
  String get safetyDisclaimerTitle => 'Avertissement de la plateforme';

  @override
  String get safetyDisclaimerBody =>
      'La plateforme n’est pas responsable des paiements effectués à l’avance ni des accords conclus directement entre les parties.';

  @override
  String get safetyDontShowAgain => 'Ne plus afficher';

  @override
  String get safetyCancel => 'Annuler';

  @override
  String get safetyProceedToChat => 'Continuer vers la discussion';

  @override
  String get detailOwnListing => 'Il s\'agit de votre propre annonce.';

  @override
  String get detailConditionFallback => 'Retrait sur place';

  @override
  String detailViews(Object count) {
    return '$count vues';
  }

  @override
  String get detailDetails => 'Détails';

  @override
  String get detailNoDescription => 'Aucune description fournie.';

  @override
  String get detailRelated => 'Annonces similaires';

  @override
  String get detailMessageSeller => 'Écrire';

  @override
  String detailPostedMinutes(Object count) {
    return 'Il y a $count min';
  }

  @override
  String detailPostedHours(Object count) {
    return 'Il y a $count h';
  }

  @override
  String detailPostedDays(Object count) {
    return 'Il y a $count j';
  }

  @override
  String get onbBizTitle => 'Configuration du profil de la boutique';

  @override
  String get onbBizTakePhoto => 'Prendre une photo avec l\'appareil';

  @override
  String get onbBizChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get onbBizSelectBanner => 'Sélectionner la bannière de la boutique';

  @override
  String get onbBizSelectLogo => 'Sélectionner le logo de la boutique';

  @override
  String onbBizBannerPickFailed(Object error) {
    return 'Échec de la sélection de l\'image de bannière : $error';
  }

  @override
  String onbBizAvatarPickFailed(Object error) {
    return 'Échec de la sélection de l\'image d\'avatar : $error';
  }

  @override
  String get onbBizUploadBanner => 'Télécharger la bannière de la boutique';

  @override
  String get onbBizChangeBanner => 'Changer la bannière';

  @override
  String get onbBizShopNameLabel => 'Nom de la boutique*';

  @override
  String get onbBizShopNameRequired => 'Le nom de la boutique est requis';

  @override
  String get onbBizShopLocationLabel => 'Emplacement de la boutique*';

  @override
  String get onbBizShopLocationRequired =>
      'L\'emplacement de la boutique est requis';

  @override
  String get onbBizShopDescriptionLabel => 'Description de la boutique*';

  @override
  String get onbBizShopDescriptionHint =>
      'Parlez à vos clients de vos produits et services...';

  @override
  String get onbBizDescriptionRequired => 'La description est requise';

  @override
  String get onbBizSupportPhoneLabel =>
      'Téléphone d\'assistance de l\'entreprise*';

  @override
  String get onbBizPhoneRequired => 'Le téléphone est requis';

  @override
  String get onbBizSaved => 'Boutique enregistrée.';

  @override
  String get onbBizSaveFailed =>
      'Impossible d\'enregistrer votre boutique. Veuillez réessayer.';

  @override
  String get onbBizSaveContinue =>
      'Enregistrer et continuer vers le tableau de bord';

  @override
  String get onbIndChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get onbIndTakePhoto => 'Prendre une photo';

  @override
  String get onbIndRemovePhoto => 'Supprimer la photo';

  @override
  String onbIndImagePickFailed(Object error) {
    return 'Échec de la sélection de l\'image : $error';
  }

  @override
  String onbIndSubmissionFailed(Object error) {
    return 'Échec de l\'envoi : $error';
  }

  @override
  String get onbIndAppBarTitle => 'Configurer le profil vendeur';

  @override
  String get onbIndHeaderTitle => 'Devenez vendeur particulier';

  @override
  String get onbIndHeaderSubtitle =>
      'Configurez votre profil de vendeur personnel pour commencer à publier des articles d\'occasion et échanger avec les acheteurs locaux.';

  @override
  String get onbIndNameLabel => 'Nom complet / Nom affiché *';

  @override
  String get onbIndNameHint => 'ex. : Jeanne Dupont';

  @override
  String get onbIndNameRequired => 'Veuillez saisir votre nom';

  @override
  String get onbIndNameTooShort =>
      'Le nom doit comporter au moins 2 caractères';

  @override
  String get onbIndPhoneLabel => 'Numéro de téléphone *';

  @override
  String get onbIndPhoneHint => '+1 234 567 8900';

  @override
  String get onbIndPhoneHelper =>
      'Pour la communication avec les acheteurs et la vérification';

  @override
  String get onbIndPhoneRequired => 'Veuillez saisir votre numéro de téléphone';

  @override
  String get onbIndPhoneInvalid =>
      'Veuillez saisir un numéro de téléphone valide';

  @override
  String get onbIndBioLabel => 'Courte biographie (facultatif)';

  @override
  String get onbIndBioHint =>
      'Parlez un peu aux acheteurs de ce que vous vendez (ex. : « Je liquide des gadgets tech et du matériel de plein air en bon état ! »)';

  @override
  String get onbIndInfoBanner =>
      'Les comptes de vendeur particulier sont destinés aux ventes privées et non commerciales. Vous pouvez passer à une formule professionnelle à tout moment par la suite.';

  @override
  String get onbIndSubmitButton => 'Terminer le profil et ouvrir l\'espace';

  @override
  String get roleUpdateError =>
      'Impossible de mettre à jour votre type de compte.';

  @override
  String get roleAppBarTitle => 'Choisir le type de compte';

  @override
  String get roleHeading => 'Comment allez-vous utiliser la plateforme ?';

  @override
  String get roleSubheading =>
      'Vous pouvez modifier votre offre ou vous abonner à tout moment dans les paramètres.';

  @override
  String get roleBuyerTitle => 'Acheteur (Particulier)';

  @override
  String get roleBuyerSubtitle =>
      'Parcourez les articles, discutez avec les vendeurs, enregistrez vos favoris.';

  @override
  String get roleBadgeFree => 'GRATUIT';

  @override
  String get roleBuyerSellerTitle => 'Acheteur + Vendeur (Particulier)';

  @override
  String get roleBuyerSellerSubtitle =>
      'Publiez et gérez vos articles depuis votre tableau de bord vendeur personnel.';

  @override
  String get roleBadgeSubscription => 'ABONNEMENT';

  @override
  String get roleBusinessTitle => 'Boutique professionnelle';

  @override
  String get roleBusinessSubtitle =>
      'Vitrine personnalisée, bannière/logo sur mesure et fonctionnalités de boutique.';

  @override
  String get roleBadgeBusiness => 'OFFRE PRO';

  @override
  String get roleContinueFree => 'Commencer (Gratuit)';

  @override
  String get roleContinuePaid => 'Continuer vers l\'offre d\'abonnement';

  @override
  String get sellerDashTitle => 'Mon espace vendeur';

  @override
  String get sellerDashHomeTooltip => 'Aller à l\'accueil';

  @override
  String get sellerDashSellItem => 'Vendre un article';

  @override
  String get sellerDashActiveItems => 'Articles actifs';

  @override
  String get sellerDashTotalEarned => 'Total gagné';

  @override
  String get sellerDashTotalViews => 'Vues totales';

  @override
  String get sellerDashInquiries => 'Demandes';

  @override
  String sellerDashActiveTab(Object count) {
    return 'Annonces actives ($count)';
  }

  @override
  String sellerDashSoldTab(Object count) {
    return 'Vendus ($count)';
  }

  @override
  String get sellerDashAccountName => 'Compte vendeur personnel';

  @override
  String get sellerDashAccountTier =>
      'Formule individuelle • Membre depuis 2026';

  @override
  String get sellerDashIndividualBadge => 'INDIVIDUEL';

  @override
  String get sellerDashBusinessBadge => 'ENTREPRISE';

  @override
  String get sellerDashCompanyBadge => 'SOCIÉTÉ';

  @override
  String get sellerDashViewProfile => 'Voir le profil';

  @override
  String get homeNearMe => 'À proximité';

  @override
  String get searchRecent => 'Recherches récentes';

  @override
  String get searchClearRecents => 'Effacer';

  @override
  String get searchEmptyPrompt =>
      'Cherchez tout ce que vous voulez sur Mambanda Market.';

  @override
  String searchNoResults(Object query) {
    return 'Aucun résultat pour « $query ».';
  }

  @override
  String get searchNoResultsFiltered => 'Aucun résultat avec ces filtres.';

  @override
  String searchResultsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get filterCategory => 'Catégorie';

  @override
  String get filterPrice => 'Prix';

  @override
  String get filterCondition => 'État';

  @override
  String get filterSort => 'Trier';

  @override
  String get filterReset => 'Tout réinitialiser';

  @override
  String get filterApply => 'Appliquer';

  @override
  String get filterAny => 'Tous';

  @override
  String get sortNewest => 'Plus récentes';

  @override
  String get sortPriceLow => 'Prix : croissant';

  @override
  String get sortPriceHigh => 'Prix : décroissant';

  @override
  String get sortNearest => 'Les plus proches';

  @override
  String get priceMin => 'Min';

  @override
  String get priceMax => 'Max';

  @override
  String get locationDenied =>
      'La localisation est désactivée pour Mambanda, nous ne pouvons donc pas indiquer les distances.';

  @override
  String get locationDeniedForever =>
      'La localisation est bloquée pour Mambanda. Vous pouvez la réactiver dans les Réglages de votre téléphone.';

  @override
  String get locationServicesOff =>
      'Activez la localisation sur votre téléphone pour voir ce qui se trouve près de vous.';

  @override
  String get locationUnavailable =>
      'Impossible de déterminer votre position. Réessayez dans un instant.';

  @override
  String get createUseMyLocation => 'Utiliser ma position actuelle';

  @override
  String get createLocationCaptured =>
      'Les acheteurs verront à peu près la distance.';

  @override
  String get createLocationRemove => 'Retirer';

  @override
  String hubBackfillBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de vos annonces n’indiquent pas la distance aux acheteurs',
      one: '1 de vos annonces n’indique pas la distance aux acheteurs',
    );
    return '$_temp0';
  }

  @override
  String get hubBackfillAction => 'Ajouter ma position';

  @override
  String get hubBackfillDismiss => 'Plus tard';

  @override
  String get hubBackfillConfirmTitle =>
      'Ajouter votre position à ces annonces ?';

  @override
  String hubBackfillConfirmBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Votre position approximative sera ajoutée à $count annonces.',
      one: 'Votre position approximative sera ajoutée à 1 annonce.',
    );
    return '$_temp0 Les acheteurs voient une distance, jamais une adresse, et vous pouvez la retirer en modifiant l’annonce.';
  }

  @override
  String get hubBackfillConfirm => 'Ajouter';

  @override
  String hubBackfillDone(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajoutée à $count annonces.',
      one: 'Ajoutée à 1 annonce.',
    );
    return '$_temp0';
  }

  @override
  String get hubBackfillFailed =>
      'Impossible de mettre à jour toutes les annonces. Réessayez plus tard.';

  @override
  String get sellerDashStatActive => 'Actives';

  @override
  String get sellerDashStatSold => 'Vendues';

  @override
  String get sellerDashStatViews => 'Vues';

  @override
  String get sellerDashStatInquiries => 'Demandes';

  @override
  String get sellerDashItemUpdated => 'Annonce mise à jour.';

  @override
  String get sellerDashListingsUnlimited => 'Annonces illimitées';

  @override
  String sellerDashListingsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annonces restantes',
      one: '1 annonce restante',
      zero: 'Plus d\'annonce disponible',
    );
    return '$_temp0';
  }

  @override
  String get sellerDashGoToMarketplace => 'Aller à la place de marché';

  @override
  String get sellerDashTryAgain => 'Réessayer';

  @override
  String get sellerDashNoActiveItems => 'Aucun article actif pour le moment.';

  @override
  String sellerDashImgsCount(Object count) {
    return '$count images';
  }

  @override
  String sellerDashViewsCount(Object count) {
    return '$count vues';
  }

  @override
  String sellerDashChatsCount(Object count) {
    return '$count discussions';
  }

  @override
  String get sellerDashMarkAsSold => 'Marquer comme vendu';

  @override
  String get sellerDashEdit => 'Modifier';

  @override
  String get sellerDashDelete => 'Supprimer';

  @override
  String get sellerDashNoSoldItems => 'Aucun article vendu pour le moment.';

  @override
  String sellerDashSoldTo(Object buyer, Object date) {
    return 'Vendu à $buyer le $date';
  }

  @override
  String get sellerDashDeleteTitle => 'Supprimer l\'annonce ?';

  @override
  String sellerDashDeleteConfirm(Object title) {
    return 'Voulez-vous vraiment supprimer « $title » ?';
  }

  @override
  String get sellerDashCancel => 'Annuler';

  @override
  String get sellerDashListingDeleted => 'Annonce supprimée.';

  @override
  String get sellerDashListedSuccess => 'Article mis en vente avec succès !';

  @override
  String sellerDashMarkedSold(Object title) {
    return '« $title » marqué comme vendu !';
  }

  @override
  String get sellerDashSignInPrompt =>
      'Connectez-vous pour voir votre espace vendeur.';

  @override
  String get sellerDashLoadError =>
      'Impossible de charger vos annonces. Vérifiez votre connexion.';

  @override
  String get subSelectPlan => 'Choisir un forfait';

  @override
  String get subBusinessStorePlans => 'Forfaits boutique professionnelle';

  @override
  String get subSellerSubscriptions => 'Abonnements vendeur';

  @override
  String get subChoosePlanSubtitle =>
      'Choisissez le forfait adapté à vos objectifs de croissance.';

  @override
  String get subBillingMonthly => 'Mensuel';

  @override
  String get subBillingYearly => 'Annuel (Économisez 20 %)';

  @override
  String get subTermsOfUse => 'Conditions d\'utilisation';

  @override
  String get subPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get subRestorePurchases => 'Restaurer les achats';

  @override
  String subSubscribeTo(Object name) {
    return 'S\'abonner à $name';
  }

  @override
  String get subPerMonth => '/ mois';

  @override
  String get subBilledAnnually => 'Facturé annuellement';

  @override
  String get subPlanClassic => 'Classique';

  @override
  String get subPlanProBusiness => 'Pro Entreprise';

  @override
  String get subPlanVipEnterprise => 'VIP Entreprise';

  @override
  String get subPlanProSeller => 'Vendeur Pro';

  @override
  String get subPlanVipSeller => 'Vendeur VIP';

  @override
  String get subBadgeMostPopular => 'LE PLUS POPULAIRE';

  @override
  String get subBadgeExclusive => 'EXCLUSIF';

  @override
  String get subBadgeBestValue => 'MEILLEUR RAPPORT QUALITÉ-PRIX';

  @override
  String get subBadgeTopSeller => 'MEILLEUR VENDEUR';

  @override
  String get subFeatBasicStorefront => 'Page vitrine de base';

  @override
  String get subFeatUpTo25Listings => 'Jusqu\'à 25 annonces actives';

  @override
  String get subFeatStandardSearchRanking => 'Classement de recherche standard';

  @override
  String get subFeatBasicCustomerAnalytics => 'Analyses clients de base';

  @override
  String get subFeatCustomBrandedStorefront =>
      'Vitrine entièrement personnalisée à votre marque';

  @override
  String get subFeatUnlimitedActiveListings => 'Annonces actives illimitées';

  @override
  String get subFeatPrioritySearchRanking =>
      'Classement de recherche prioritaire';

  @override
  String get subFeatCustomLogoBanner =>
      'Logo et bannière de boutique personnalisés';

  @override
  String get subFeatAdvancedSalesAnalytics => 'Analyses de ventes avancées';

  @override
  String get subFeatAllProFeatures => 'Toutes les fonctionnalités Pro incluses';

  @override
  String get subFeatTopTierHomepage =>
      'Placement de premier plan sur la page d\'accueil';

  @override
  String get subFeatDedicatedAccountManager => 'Gestionnaire de compte dédié';

  @override
  String get subFeatZeroTransactionFees =>
      'Aucuns frais de transaction sur la marketplace';

  @override
  String get subFeatVerifiedBusinessBadge => 'Badge entreprise vérifiée';

  @override
  String get subFeatPostUpTo5Items => 'Publiez jusqu\'à 5 articles';

  @override
  String get subFeatPersonalSellerDashboard =>
      'Tableau de bord vendeur personnel';

  @override
  String get subFeatStandardSupport => 'Support standard';

  @override
  String get subFeatUnlimitedItemListings => 'Annonces d\'articles illimitées';

  @override
  String get subFeatDirectBuyerMessaging =>
      'Messagerie directe avec les acheteurs';

  @override
  String get subFeatFeaturedListingBadges =>
      'Badges d\'annonces mises en avant';

  @override
  String get subFeatTopPlacementSearch =>
      'Placement en tête des résultats de recherche';

  @override
  String get subFeatInstantPushNotifications =>
      'Notifications push instantanées aux acheteurs';

  @override
  String get subFeat247PrioritySupport => 'Support prioritaire 24/7';

  @override
  String get sellerDashSoldItemFallback => 'Article vendu';

  @override
  String get sellerDashBuyerFallback => 'Acheteur';

  @override
  String get sellerDashGeneralCategory => 'Général';

  @override
  String get blockedTitle => 'Compte bloqué';

  @override
  String get blockedBodyDefault =>
      'Votre compte a été bloqué et ne peut plus être utilisé sur Mambanda Market.';

  @override
  String get suspendedTitle => 'Compte suspendu';

  @override
  String get suspendedBodyDefault =>
      'Votre compte a été temporairement suspendu.';

  @override
  String suspendedUntil(Object date) {
    return 'La suspension prend fin le $date';
  }

  @override
  String get suspendedIndefinite =>
      'Cette suspension n\'a pas de date de fin définie.';

  @override
  String get moderationContactSupport =>
      'Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter le support.';

  @override
  String get moderationCheckAgain => 'Vérifier à nouveau';

  @override
  String get moderationSignOut => 'Se déconnecter';

  @override
  String get moderationStillRestricted =>
      'Votre compte est toujours restreint.';

  @override
  String get reportListing => 'Signaler l\'annonce';

  @override
  String get reportSeller => 'Signaler le vendeur';

  @override
  String get reportReasonLabel => 'Motif';

  @override
  String get reportReasonSpam => 'Spam ou arnaque';

  @override
  String get reportReasonProhibited => 'Article interdit ou illégal';

  @override
  String get reportReasonOffensive => 'Offensant ou inapproprié';

  @override
  String get reportReasonCounterfeit => 'Contrefaçon ou trompeur';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get reportDetailsLabel => 'Détails (facultatif)';

  @override
  String get reportDetailsHint =>
      'Ajoutez tout ce qui peut nous aider à examiner ce signalement.';

  @override
  String get reportSubmit => 'Envoyer le signalement';

  @override
  String get reportSuccess => 'Merci — votre signalement a été envoyé.';

  @override
  String get reportError =>
      'Impossible d\'envoyer le signalement. Veuillez réessayer.';

  @override
  String get reportSignInRequired => 'Connectez-vous pour signaler.';

  @override
  String get reportSelectReason => 'Veuillez choisir un motif.';

  @override
  String get orderStatusPendingPayment => 'En attente de paiement';

  @override
  String get orderStatusPaid => 'Payée';

  @override
  String get orderStatusFulfilled => 'Expédiée';

  @override
  String get orderStatusCompleted => 'Terminée';

  @override
  String get orderStatusCancelled => 'Annulée';

  @override
  String get orderStatusRefunded => 'Remboursée';

  @override
  String get payoutStatusPending => 'En attente';

  @override
  String get payoutStatusProcessing => 'En cours';

  @override
  String get payoutStatusPaid => 'Versé';

  @override
  String get payoutStatusFailed => 'Échoué';

  @override
  String get payoutStatusCancelled => 'Annulé';

  @override
  String get detailBuyNow => 'Acheter';

  @override
  String get detailVerifiedCompany => 'Entreprise vérifiée';

  @override
  String get detailBuyerProtected =>
      'Achat protégé — nous conservons votre paiement jusqu\'à ce que vous confirmiez la livraison.';

  @override
  String get checkoutTitle => 'Commande';

  @override
  String get checkoutQuantity => 'Quantité';

  @override
  String get checkoutEscrowTitle => 'Votre argent est protégé';

  @override
  String get checkoutEscrowBody =>
      'Nous conservons votre paiement en sécurité. Le vendeur n\'est payé qu\'une fois que vous confirmez avoir reçu votre commande.';

  @override
  String get checkoutDeliveryTitle => 'Informations de livraison';

  @override
  String get checkoutNameLabel => 'Nom complet';

  @override
  String get checkoutNameRequired => 'Veuillez saisir le nom du destinataire';

  @override
  String get checkoutPhoneLabel => 'Numéro de téléphone';

  @override
  String get checkoutPhoneRequired => 'Veuillez saisir un numéro de téléphone';

  @override
  String get checkoutAddressLabel => 'Adresse';

  @override
  String get checkoutAddressRequired =>
      'Veuillez saisir une adresse de livraison';

  @override
  String get checkoutCityLabel => 'Ville';

  @override
  String get checkoutCityRequired => 'Veuillez saisir une ville';

  @override
  String get checkoutNoteLabel => 'Note pour le vendeur (facultatif)';

  @override
  String get checkoutNoteHint => 'Point de repère, heure de livraison, taille…';

  @override
  String get checkoutSummaryTitle => 'Récapitulatif de la commande';

  @override
  String checkoutUnitPrice(Object price, Object count) {
    return '$price × $count';
  }

  @override
  String get checkoutSubtotal => 'Sous-total';

  @override
  String get checkoutTotal => 'Total';

  @override
  String get checkoutPaymentTitle => 'Moyen de paiement';

  @override
  String get checkoutMethodMtn => 'MTN Mobile Money';

  @override
  String get checkoutMethodOrange => 'Orange Money';

  @override
  String get checkoutMomoLabel => 'Numéro Mobile Money';

  @override
  String get checkoutMomoHelper =>
      'Vous recevrez une demande sur ce numéro pour valider le paiement.';

  @override
  String get checkoutMomoRequired => 'Veuillez saisir le numéro à débiter';

  @override
  String get checkoutFixFields =>
      'Veuillez remplir les champs en surbrillance.';

  @override
  String get appearance => 'Apparence';

  @override
  String get appearanceSystem => 'Par défaut du système';

  @override
  String get appearanceLight => 'Clair';

  @override
  String get appearanceDark => 'Sombre';

  @override
  String checkoutPayNow(Object amount) {
    return 'Payer $amount en toute sécurité';
  }

  @override
  String get checkoutSignInRequired =>
      'Connectez-vous pour acheter cet article.';

  @override
  String get checkoutOrderFailed =>
      'Impossible de passer votre commande. Veuillez réessayer.';

  @override
  String get checkoutPaymentPending =>
      'Paiement lancé. Validez la demande sur votre téléphone pour terminer.';

  @override
  String get checkoutPaymentOpenFailed =>
      'Impossible d\'ouvrir la page de paiement. Vous pouvez repayer depuis la commande.';

  @override
  String get checkoutPaymentFailed =>
      'Commande enregistrée, mais le paiement n\'a pas pu démarrer. Vous pouvez payer depuis la commande.';

  @override
  String get myOrders => 'Mes commandes';

  @override
  String get myOrdersSubtitle => 'Suivez et consultez vos commandes';

  @override
  String get inviteFriendsSubtitle => 'Gagnez des récompenses ensemble';

  @override
  String get ordersTitle => 'Mes commandes';

  @override
  String get ordersEmpty => 'Vous n\'avez encore rien acheté.';

  @override
  String get ordersSignInRequired => 'Connectez-vous pour voir vos commandes.';

  @override
  String get ordersLoadError =>
      'Impossible de charger vos commandes. Vérifiez votre connexion.';

  @override
  String get ordersTryAgain => 'Réessayer';

  @override
  String get ordersLoadMore => 'Afficher plus';

  @override
  String ordersItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String ordersPlacedOn(Object date) {
    return 'Passée le $date';
  }

  @override
  String get orderDetailTitle => 'Commande';

  @override
  String get orderDetailLoadError => 'Impossible de charger cette commande.';

  @override
  String get orderDetailItems => 'Articles';

  @override
  String get orderDetailDelivery => 'Livraison';

  @override
  String get orderDetailNote => 'Votre note';

  @override
  String get orderDetailSubtotal => 'Sous-total';

  @override
  String get orderDetailTotal => 'Total';

  @override
  String orderDetailQuantity(Object count) {
    return 'Qté $count';
  }

  @override
  String get orderEscrowPendingTitle => 'Paiement non démarré';

  @override
  String get orderEscrowPendingBody =>
      'Rien n\'a encore été débité. Votre argent n\'est prélevé qu\'au paiement, et nous le conservons jusqu\'à ce que vous confirmiez la livraison.';

  @override
  String get orderEscrowHeldTitle => 'Nous conservons votre paiement';

  @override
  String orderEscrowHeldBody(Object amount) {
    return '$amount sont conservés en sécurité par Mambanda Market. Le vendeur ne peut pas y toucher tant que vous n\'avez pas confirmé la réception de votre commande.';
  }

  @override
  String orderEscrowAutoRelease(Object date) {
    return 'Sans confirmation de votre part, le paiement sera libéré automatiquement le $date.';
  }

  @override
  String get orderEscrowReleasedTitle => 'Paiement libéré';

  @override
  String get orderEscrowReleasedBody =>
      'Vous avez confirmé la livraison, le vendeur a donc été payé. Merci.';

  @override
  String get orderPaidDirectTitle => 'Payé au vendeur';

  @override
  String get orderPaidDirectBody =>
      'Cette boutique est payée dès que vous payez : il n\'y avait donc rien à retenir ni à confirmer de votre part.';

  @override
  String get orderEscrowRefundedTitle => 'Paiement remboursé';

  @override
  String get orderEscrowRefundedBody => 'Votre paiement vous a été restitué.';

  @override
  String get shipmentCodeTitle => 'Votre code de livraison';

  @override
  String get shipmentCodeBody =>
      'Lisez ce code au livreur au moment où il vous remet votre commande. Ne le communiquez pas avant — c\'est ainsi que nous savons que vous avez bien reçu votre colis.';

  @override
  String get shipmentOnTheRoadTitle => 'En route';

  @override
  String get shipmentOnTheRoadBody =>
      'Un livreur a votre commande et se dirige vers vous.';

  @override
  String get shipmentPreparingTitle => 'En préparation';

  @override
  String get shipmentPreparingBody =>
      'La boutique prépare votre commande pour la livraison.';

  @override
  String get shipmentDeliveredTitle => 'Livrée';

  @override
  String shipmentDeliveredBody(Object date) {
    return 'Remise le $date.';
  }

  @override
  String get shipmentFailedTitle => 'Problème de livraison';

  @override
  String get shipmentFailedBody =>
      'Le livreur n\'a pas pu effectuer cette livraison. La boutique vous contactera.';

  @override
  String get orderConfirmDelivery => 'Confirmer la livraison';

  @override
  String get orderConfirmTitle => 'Confirmer la livraison ?';

  @override
  String orderConfirmBody(Object amount) {
    return 'Cela libère $amount au profit du vendeur. Ne confirmez qu\'une fois votre commande reçue — cette action est irréversible.';
  }

  @override
  String get orderConfirmKeep => 'Pas encore';

  @override
  String get orderConfirmRelease => 'Oui, libérer le paiement';

  @override
  String get orderConfirmedSuccess =>
      'Livraison confirmée. Le vendeur a été payé.';

  @override
  String get orderCancel => 'Annuler la commande';

  @override
  String get orderCancelTitle => 'Annuler cette commande ?';

  @override
  String get orderCancelBody =>
      'La commande sera annulée et rien ne sera débité.';

  @override
  String get orderCancelKeep => 'Conserver la commande';

  @override
  String get orderCancelConfirm => 'Annuler la commande';

  @override
  String get orderCancelledSuccess => 'Commande annulée.';

  @override
  String get orderPayNow => 'Payer maintenant';

  @override
  String get orderActionFailed =>
      'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get companyDashboard => 'Tableau de bord entreprise vérifiée';

  @override
  String get companyDashOrdersTab => 'Commandes';

  @override
  String get companyDashWalletTab => 'Portefeuille';

  @override
  String get companyDashPayoutsTab => 'Retraits';

  @override
  String get companyDashSignInRequired =>
      'Connectez-vous pour ouvrir votre tableau de bord.';

  @override
  String get companyDashNoOrders => 'Aucune commande pour le moment.';

  @override
  String get companyDashOrdersLoadError =>
      'Impossible de charger vos commandes. Vérifiez votre connexion.';

  @override
  String companyDashDeliverTo(Object name) {
    return 'Livrer à $name';
  }

  @override
  String get companyDashMarkFulfilled => 'Marquer comme expédiée';

  @override
  String get companyDashFulfilTitle => 'Marquer comme expédiée ?';

  @override
  String get companyDashFulfilBody =>
      'Confirmez que vous avez remis ou expédié cette commande. L\'acheteur est ensuite invité à confirmer la livraison, ce qui libère votre paiement.';

  @override
  String get companyDashFulfilCancel => 'Not yet';

  @override
  String get companyDashFulfilConfirm => 'Mark fulfilled';

  @override
  String get companyDashFulfilledSuccess => 'Order marked as fulfilled.';

  @override
  String get walletAvailableTitle => 'Solde disponible';

  @override
  String get walletAvailableHint => 'Prêt à être retiré';

  @override
  String get walletEscrowTitle => 'Sous séquestre';

  @override
  String get walletEscrowHint =>
      'Pas encore à vous — libéré quand les acheteurs confirment la livraison';

  @override
  String get walletLedgerTitle => 'Activité du portefeuille';

  @override
  String get walletNoEntries => 'Aucune activité pour le moment.';

  @override
  String get walletLoadError =>
      'Impossible de charger votre portefeuille. Vérifiez votre connexion.';

  @override
  String get walletKindEscrowHold => 'Mis sous séquestre';

  @override
  String get walletKindEscrowRelease => 'Séquestre libéré';

  @override
  String get walletKindCommission => 'Commission de la plateforme';

  @override
  String get walletKindPayout => 'Retrait';

  @override
  String get walletKindRefund => 'Remboursement';

  @override
  String get walletKindSale => 'Vente';

  @override
  String get walletKindOther => 'Ajustement';

  @override
  String walletOrderRef(String reference) {
    return 'Commande $reference';
  }

  @override
  String get payoutRequestCta => 'Demander un retrait';

  @override
  String get payoutRequestTitle => 'Demander un retrait';

  @override
  String payoutAvailableNote(String amount) {
    return 'Vous pouvez retirer jusqu\'à $amount.';
  }

  @override
  String get payoutAmountLabel => 'Montant (FCFA)';

  @override
  String get payoutAmountRequired => 'Saisissez un montant';

  @override
  String get payoutAmountInvalid => 'Saisissez un montant valide';

  @override
  String payoutAmountTooHigh(String amount) {
    return 'C\'est supérieur à votre solde disponible de $amount.';
  }

  @override
  String get payoutMethodLabel => 'Mode de retrait';

  @override
  String get payoutMethodMtn => 'MTN Mobile Money';

  @override
  String get payoutMethodOrange => 'Orange Money';

  @override
  String get payoutMethodBank => 'Virement bancaire';

  @override
  String get payoutDestinationLabel => 'Numéro ou compte';

  @override
  String get payoutDestinationRequired => 'Indiquez où envoyer l\'argent';

  @override
  String get payoutDestinationNameLabel => 'Nom du titulaire (facultatif)';

  @override
  String get payoutSubmit => 'Demander le retrait';

  @override
  String get payoutRequested => 'Retrait demandé.';

  @override
  String get payoutError =>
      'Impossible de demander le retrait. Veuillez réessayer.';

  @override
  String get payoutsEmpty => 'Aucun retrait pour le moment.';

  @override
  String get payoutsLoadError =>
      'Impossible de charger vos retraits. Vérifiez votre connexion.';

  @override
  String payoutRequestedOn(String date) {
    return 'Demandé le $date';
  }

  @override
  String get homeSearchHint =>
      'Rechercher un article, une marque, une catégorie…';

  @override
  String get homeGreetingMorning => 'Bonjour';

  @override
  String get homeGreetingAfternoon => 'Bon après-midi';

  @override
  String get homeGreetingEvening => 'Bonsoir';

  @override
  String get homeGreetingSubtitle =>
      'Trouvez quelque chose de formidable aujourd\'hui';

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeMoreCategories => 'Plus';

  @override
  String get splashTagline => 'Acheter, vendre, échanger';

  @override
  String get upgradeRequiredTitle => 'Abonnement requis';

  @override
  String get upgradeRequiredBody =>
      'Publier de nouvelles annonces nécessite une formule premium. Voulez-vous passer à un abonnement supérieur maintenant ?';

  @override
  String get upgradeCancel => 'Annuler';

  @override
  String get upgradeConfirm => 'Mettre à niveau';

  @override
  String apiRequestFailed(int code) {
    return 'Échec de la requête ($code)';
  }

  @override
  String get imagePlaceholder => 'Sans photo';

  @override
  String get signUpAlreadyRegistered =>
      'Cette adresse a déjà un compte. Connectez-vous plutôt.';

  @override
  String get signUpGoToSignIn => 'Se connecter';

  @override
  String get updateRequiredTitle => 'Cette version ne fonctionne plus';

  @override
  String get updateRequiredBody =>
      'Une version plus récente de Mambanda Market est nécessaire pour continuer. Installez-la pour retrouver vos annonces et vos messages.';

  @override
  String get updateDownload => 'Obtenir la mise à jour';

  @override
  String get updateOpenStore => 'Mettre à jour sur Google Play';

  @override
  String get updateRetry => 'J\'ai déjà mis à jour';

  @override
  String get updateDismiss => 'Ignorer';

  @override
  String updateNudgeBody(String version) {
    return 'La version $version est prête. Mettez à jour pour profiter des dernières corrections et nouveautés.';
  }

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateDownloadedTitle => 'Mise à jour téléchargée';

  @override
  String get updateRestart => 'Redémarrer';

  @override
  String get contactSupport => 'Contacter l’assistance';

  @override
  String get contactSupportSub => 'Questions, problèmes ou remarques';

  @override
  String get supportTitle => 'Contacter l’assistance';

  @override
  String get supportSubject => 'Objet';

  @override
  String get supportMessage => 'Message';

  @override
  String supportReplyTo(String email) {
    return 'Nous vous répondrons à $email.';
  }

  @override
  String get supportSend => 'Envoyer';

  @override
  String get supportSent => 'Merci — votre message a été envoyé.';

  @override
  String get supportFailed =>
      'Impossible d’envoyer votre message. Veuillez réessayer.';

  @override
  String get supportTooMany =>
      'Vous avez envoyé plusieurs messages récemment. Réessayez dans une heure.';

  @override
  String get supportTooShort =>
      'Veuillez ajouter un objet et quelques mots de plus.';

  @override
  String get supportSignInRequired =>
      'Connectez-vous pour contacter l’assistance.';

  @override
  String get updateAvailableTitle => 'Une nouvelle version est disponible';

  @override
  String get updateBannerBody =>
      'Mettez à jour maintenant pour ne pas perdre l\'accès.';

  @override
  String get updateVerySoon =>
      'Cette version cesse de fonctionner dans moins d\'une minute';

  @override
  String updateStopsIn(String left) {
    return 'Cette version cesse de fonctionner dans $left';
  }

  @override
  String updateInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String updateInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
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
  String get trendingTitle => 'Tendances';

  @override
  String get promoClose => 'Fermer';

  @override
  String get shipFabLabel => 'Expédier';

  @override
  String get shipTitle => 'Faire expédier';

  @override
  String get shipIntro =>
      'Dites-nous ce que vous voulez et où cela doit aller. Nous vous répondrons avec un prix dans cette conversation.';

  @override
  String get shipSignInRequired =>
      'Connectez-vous pour demander une expédition.';

  @override
  String get shipPathQuestion => 'Que voulez-vous faire expédier ?';

  @override
  String get shipPathMarketTitle => 'Depuis Mambanda';

  @override
  String get shipPathMarketBody => 'Choisissez un produit déjà en ligne ici';

  @override
  String get shipPathOtherTitle => 'Autre chose';

  @override
  String get shipPathOtherBody => 'Collez un lien ou décrivez-le';

  @override
  String get shipChange => 'Modifier';

  @override
  String get shipPickProduct => 'Choisir un produit';

  @override
  String get shipLinkLabel => 'Lien vers le produit';

  @override
  String get shipLinkLabelOptional => 'Lien vers le produit (facultatif)';

  @override
  String get shipLinkHint => 'Où vous l\'avez vu — https://…';

  @override
  String get shipDescriptionLabel => 'De quoi s\'agit-il ?';

  @override
  String get shipDescriptionHint =>
      'Marque, modèle, couleur, taille — tout ce qui nous aide à trouver le bon';

  @override
  String get shipItemRequired => 'Décrivez-le, ou collez un lien au-dessus';

  @override
  String get shipPhotosLabel => 'Photos';

  @override
  String get shipPhotosHint => 'Facultatif. Une capture d\'écran suffit.';

  @override
  String get shipPhotoLimit => 'Six photos nous suffisent.';

  @override
  String get shipCategoryLabel => 'De quel type d\'article s\'agit-il ?';

  @override
  String get shipCategoryRequired => 'Choisissez une catégorie';

  @override
  String get shipChooseCategory => 'Choisir une catégorie';

  @override
  String get shipSizeLabel => 'Quelle taille ?';

  @override
  String get shipSizeRequired => 'Choisissez une taille';

  @override
  String get shipSizeCustomLabel => 'Décrivez la taille';

  @override
  String get shipSizeCustomHint => 'Environ quelle taille et quel poids';

  @override
  String get shipSizeCustomRequired => 'Dites-nous environ quelle taille';

  @override
  String get shipSizeNoPresets =>
      'Dites-nous environ quelle taille et quel poids.';

  @override
  String get shipSizeOther => 'Autre chose';

  @override
  String get shipRouteTitle => 'Le trajet';

  @override
  String get shipFromLabel => 'Depuis';

  @override
  String get shipFromRequired => 'D\'où cela vient-il ?';

  @override
  String get shipToLabel => 'Vers';

  @override
  String get shipToRequired => 'Où devons-nous livrer ?';

  @override
  String get shipOther => 'Ailleurs';

  @override
  String get shipOtherPlace => 'Où ?';

  @override
  String get shipBudgetLabel => 'Votre budget';

  @override
  String get shipBudgetHint =>
      'Facultatif — cela nous aide à vous dire vite si c\'est faisable';

  @override
  String get shipContactTitle => 'Pour vous joindre';

  @override
  String get shipNameLabel => 'Votre nom';

  @override
  String get shipPhoneLabel => 'Numéro de téléphone';

  @override
  String get shipPhoneRequired => 'Il nous faut un numéro pour vous joindre';

  @override
  String get shipAddressLabel => 'Adresse de livraison';

  @override
  String get shipAddressHint => 'Facultatif — un point de repère suffit';

  @override
  String get shipNoteLabel => 'Autre chose à nous dire ?';

  @override
  String get shipStepItem => 'Article';

  @override
  String get shipStepRoute => 'Trajet';

  @override
  String get shipStepQuote => 'Prix';

  @override
  String get shipStepConfirm => 'Confirmer';

  @override
  String get shipBack => 'Retour';

  @override
  String get shipContinue => 'Continuer';

  @override
  String get shipConfirmRequest => 'Confirmer la demande';

  @override
  String get shipRouteIntro => 'Où le récupérons-nous, et où va-t-il ?';

  @override
  String get shipQuoteTitle => 'Choisissez une option de livraison';

  @override
  String shipQuoteIntro(String route) {
    return 'Tarifs pour $route. Vous payez le livreur à l’arrivée.';
  }

  @override
  String get shipQuoteLoading => 'Calcul de votre prix…';

  @override
  String get shipQuoteFailed => 'Impossible d’obtenir un prix pour le moment.';

  @override
  String get shipRetry => 'Réessayer';

  @override
  String get shipQuoteManualTitle =>
      'Nous vous ferons un devis dans la discussion';

  @override
  String get shipQuoteManualBody =>
      'Ce trajet ou cette taille n’est pas encore dans nos tarifs. Envoyez la demande et nous reviendrons vers vous avec un prix.';

  @override
  String shipEtaDays(int min, int max) {
    return '$min à $max jours';
  }

  @override
  String shipEtaDaysOne(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String shipEtaUpTo(int n) {
    return 'jusqu’à $n jours';
  }

  @override
  String get shipEtaSameDay => 'Le jour même';

  @override
  String get shipPayOnDelivery => 'À payer à la livraison';

  @override
  String shipPayOnDeliveryAmount(String price) {
    return '$price · à payer à la livraison';
  }

  @override
  String shipCollected(String price) {
    return '$price payés à la livraison';
  }

  @override
  String shipCodBannerTitle(String price) {
    return 'Payez $price au livreur';
  }

  @override
  String get shipCodBannerBody =>
      'Paiement à la livraison. Rien à payer avant l’arrivée.';

  @override
  String get shipSummaryTitle => 'Votre demande';

  @override
  String get shipSummaryItem => 'Article';

  @override
  String get shipSummaryRoute => 'Trajet';

  @override
  String get shipSummarySize => 'Taille';

  @override
  String get shipSummaryTier => 'Livraison';

  @override
  String get shipSummaryPrice => 'Prix';

  @override
  String get shipSummaryPriceManual => 'Devis dans la discussion';

  @override
  String get shipConfirmedTitle => 'Envoi confirmé !';

  @override
  String shipConfirmedBody(String price) {
    return 'C’est réservé. Payez $price au livreur à l’arrivée.';
  }

  @override
  String get shipRequestSentTitle => 'Demande envoyée';

  @override
  String get shipRequestSentBody =>
      'Nous reviendrons vers vous avec un prix dans la discussion.';

  @override
  String get shipReferenceLabel => 'Référence';

  @override
  String get shipViewTracking => 'Suivre l’envoi';

  @override
  String get shipDownloadConfirmation => 'Télécharger la confirmation';

  @override
  String get shipBackToHome => 'Retour à l’accueil';

  @override
  String get shipOpenChat => 'Ouvrir la discussion';

  @override
  String get shipTabActive => 'En cours';

  @override
  String get shipTabPast => 'Terminés';

  @override
  String get shipNoneActive => 'Rien en cours';

  @override
  String get shipNonePast => 'Aucun envoi terminé';

  @override
  String get shipArrivingToday => 'Arrive aujourd’hui';

  @override
  String shipArrivingIn(String days) {
    return 'Arrive dans $days';
  }

  @override
  String get shipArrivingLate => 'En retard — voir la discussion';

  @override
  String get shipCurrentLocation => 'Position actuelle';

  @override
  String get shipOpenInMaps => 'Ouvrir dans Maps';

  @override
  String shipNewPriceTitle(String price) {
    return 'Nouveau prix : $price';
  }

  @override
  String get shipNewPriceBody =>
      'Nous avons ajusté le prix de cette demande. Acceptez-le pour continuer.';

  @override
  String shipNewPriceUntil(String date) {
    return 'Valable jusqu’au $date';
  }

  @override
  String get shipAcceptPrice => 'Accepter le prix';

  @override
  String get shipAccepted => 'Accepté. On s’en occupe.';

  @override
  String get shipAcceptFailed => 'Impossible d’accepter le prix. Réessayez.';

  @override
  String get shipDocumentsTitle => 'Documents';

  @override
  String get shipDocConfirmation => 'Confirmation de réservation';

  @override
  String get shipDocReceipt => 'Reçu de livraison';

  @override
  String get shipDocOpen => 'Ouvrir';

  @override
  String get shipDocShare => 'Partager';

  @override
  String get shipDocNone => 'Votre confirmation apparaîtra ici sous peu.';

  @override
  String get shipDocNotReady => 'Pas encore prêt — réessayez dans un instant.';

  @override
  String get shipDocOpenFailed => 'Impossible d’ouvrir le document.';

  @override
  String shipDocEmailed(String email) {
    return 'Aussi envoyé à $email';
  }

  @override
  String get locOpenInMaps => 'Ouvrir dans Maps';

  @override
  String get locStop => 'Arrêter';

  @override
  String get locPinTitle => 'Position';

  @override
  String get locLiveTitle => 'Position en direct';

  @override
  String get locLiveEnded => 'Partage terminé';

  @override
  String get locLiveStopped => 'Partage arrêté';

  @override
  String locUntil(String time) {
    return 'jusqu’à $time';
  }

  @override
  String locUpdated(String time) {
    return 'mis à jour $time';
  }

  @override
  String get locShareOnce => 'Envoyer ma position';

  @override
  String get locShareLive => 'Partager ma position en direct';

  @override
  String get locChooseDuration => 'Pendant combien de temps ?';

  @override
  String get locFor15 => '15 minutes';

  @override
  String get locFor1h => '1 heure';

  @override
  String get locFor8h => '8 heures';

  @override
  String get locSharingBanner => 'Vous partagez votre position en direct';

  @override
  String get locServicesOff =>
      'Activez la localisation pour partager votre position.';

  @override
  String get locDenied =>
      'Mambanda a besoin de l’autorisation de localisation.';

  @override
  String get locDeniedForever =>
      'La localisation est bloquée. Activez-la dans les Réglages.';

  @override
  String get locFailed => 'Nous n’avons pas pu lire votre position.';

  @override
  String get shipPickupTitle => 'Enlèvement';

  @override
  String get shipDeliveryTitle => 'Livraison';

  @override
  String get shipDetailsTitle => 'Détails';

  @override
  String get shipPickupAddressLabel => 'Adresse d’enlèvement';

  @override
  String get shipPickupAddressHint =>
      'Boutique, rue ou point de repère — ce que nous devons chercher';

  @override
  String get shipPickupNameLabel => 'Chez qui nous récupérons';

  @override
  String get shipPickupNameHint => 'Le vendeur, la boutique, un ami';

  @override
  String get shipPickupPhoneLabel => 'Son téléphone';

  @override
  String get shipDeliveryNameHint => 'Le vôtre, ou celui qui réceptionne';

  @override
  String get shipSizeChoose => 'Choisissez une taille';

  @override
  String get shipSubmit => 'Envoyer la demande';

  @override
  String get shipFixFields => 'Il manque encore quelques informations.';

  @override
  String get shipUploadFailed =>
      'Vos photos n\'ont pas pu être envoyées. Réessayez.';

  @override
  String get shipFailed => 'Impossible d\'envoyer votre demande. Réessayez.';

  @override
  String get shipCreated => 'Envoyé. Nous répondrons ici.';

  @override
  String get shipUnavailable =>
      'Les demandes d\'expédition ne sont pas encore ouvertes.';

  @override
  String get shipTooMany =>
      'Vous avez déjà des demandes en attente de réponse.';

  @override
  String get shipListingGone => 'Ce produit n\'est plus disponible.';

  @override
  String get shipPickerTitle => 'Choisir un produit';

  @override
  String get shipPickerSearchHint => 'Rechercher par nom…';

  @override
  String get shipPickerFavorites => 'Vos favoris';

  @override
  String get shipPickerSuggested => 'Sur la place de marché';

  @override
  String get shipPickerNoMatch => 'Aucun résultat.';

  @override
  String get shipThreadTitle => 'Demande d\'expédition';

  @override
  String get shipStatusNew => 'En attente de réponse';

  @override
  String get shipStatusReviewing => 'Nous étudions la demande';

  @override
  String get shipStatusQuoted => 'Vous avez un prix';

  @override
  String get shipStatusAccepted => 'Acceptée';

  @override
  String get shipStatusSourcing => 'Nous nous le procurons';

  @override
  String get shipStatusInTransit => 'En route';

  @override
  String get shipStatusDelivered => 'Livrée';

  @override
  String get shipStatusCancelled => 'Annulée';

  @override
  String get shipStatusDeclined => 'Nous n\'avons pas pu la prendre';

  @override
  String get shipStatusExpired => 'Le prix a expiré';

  @override
  String get supportUnavailable =>
      'Le chat d\'assistance n\'est pas encore ouvert.';

  @override
  String get supportThreadTitle => 'Assistance';

  @override
  String get shipMyShipments => 'Mes expéditions';

  @override
  String get shipNewRequest => 'Demander une expédition';

  @override
  String get shipNoneYet => 'Aucune expédition';

  @override
  String get shipNoneYetBody =>
      'Demandez-nous d\'expédier un produit et vous pourrez le suivre ici.';

  @override
  String get shipTrackingTitle => 'Où ça se trouve';

  @override
  String get shipNoTrackingYet =>
      'Rien à suivre pour l\'instant. Nous mettrons ceci à jour dès que ça bouge.';

  @override
  String get shipLastSeen => 'Vu pour la dernière fois';

  @override
  String get shipChatAbout => 'En discuter';

  @override
  String shipQuotedAt(Object price) {
    return 'Devis : $price';
  }

  @override
  String shipRoute(Object from, Object to) {
    return '$from → $to';
  }

  @override
  String get trackReceived => 'Nous avons votre demande';

  @override
  String get trackSourcing => 'Nous nous le procurons';

  @override
  String get trackPickedUp => 'Récupéré';

  @override
  String get trackInTransit => 'En route';

  @override
  String get trackCustoms => 'En douane';

  @override
  String get trackArrived => 'Arrivé dans le pays';

  @override
  String get trackOutForDelivery => 'En cours de livraison';

  @override
  String get trackDelivered => 'Livré';

  @override
  String get trackDelayed => 'Retardé';

  @override
  String get trendTabNow => 'Tendances';

  @override
  String get trendTabNear => 'Près de vous';

  @override
  String get trendTabForYou => 'Pour vous';

  @override
  String get trendSaves => 'favoris';

  @override
  String get trendViews => 'vues';

  @override
  String get trendMakeOffer => 'Faire une offre';

  @override
  String get trendBuy => 'Acheter';

  @override
  String get trendJustNow => 'à l\'instant';

  @override
  String trendHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String trendDaysAgo(int days) {
    return 'il y a $days j';
  }

  @override
  String get deliveryTitle => 'Mambanda Livraison';

  @override
  String get deliveryHeroTitle => 'Besoin de faire livrer quelque chose ?';

  @override
  String get deliveryHeroBody =>
      'Enlèvement et livraison dans tout Douala. Suivi en direct, et vous payez le livreur à l\'arrivée.';

  @override
  String get deliveryShipCta => 'Faire livrer';

  @override
  String deliveryCounts(int active, int past) {
    return '$active en cours · $past livrés';
  }

  @override
  String get deliveryNoShipmentsYet => 'Aucune livraison pour l\'instant';

  @override
  String get deliveryTagline => 'Suivi en direct · Paiement à la livraison';

  @override
  String get deliveryOptionsTitle => 'Que souhaitez-vous faire ?';

  @override
  String get deliveryOptionsBody =>
      'Choisissez comment utiliser notre service de livraison.';

  @override
  String get deliveryOptPurchaseTitle => 'Livrer mon achat';

  @override
  String get deliveryOptPurchaseBody =>
      'Vous avez acheté sur Mambanda ? Nous vous l\'apportons.';

  @override
  String get deliveryOptPurchaseCta => 'Organiser la livraison';

  @override
  String get deliveryOptShipTitle => 'Envoyer un colis';

  @override
  String get deliveryOptShipBody =>
      'Vous devez envoyer quelque chose à quelqu\'un ? Obtenez un prix maintenant.';

  @override
  String get deliveryOptShipCta => 'Voir le prix';

  @override
  String get deliveryOptBuyTitle => 'Acheter et livrer';

  @override
  String get deliveryOptBuyBody =>
      'Trouvé ailleurs que sur Mambanda ? Collez le lien, on s\'occupe du reste.';

  @override
  String get deliveryOptBuyCta => 'Envoyer le lien';

  @override
  String deliveryStatOnTheWay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n colis en route',
      one: '1 colis en route',
      zero: 'Rien en route',
    );
    return '$_temp0';
  }

  @override
  String deliveryStatDelivered(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n livrés',
      one: '1 livré',
      zero: 'Aucune livraison pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String get deliveryStatTagline => 'Suivi en direct · Paiement à la livraison';

  @override
  String get shipBannerOnTheWay => 'Votre colis est en route !';

  @override
  String get shipBannerBooked => 'Nous avons votre demande';

  @override
  String get shipBannerQuoted => 'Votre prix est prêt';

  @override
  String get shipBannerDelivered => 'Livré !';

  @override
  String get shipBannerClosed => 'Cette demande est clôturée';

  @override
  String shipPackageIn(String place) {
    return 'Votre colis est à $place';
  }

  @override
  String shipUpdatedAgo(String when) {
    return 'Mis à jour $when';
  }

  @override
  String get shipJustNow => 'à l\'instant';

  @override
  String shipMinutesAgo(int n) {
    return 'il y a $n min';
  }

  @override
  String shipHoursAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String shipDaysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n jours',
      one: 'hier',
    );
    return '$_temp0';
  }

  @override
  String get shipTrackPackage => 'Suivre le colis';

  @override
  String get shipViewDetails => 'Voir les détails';

  @override
  String get shipDocumentsAndReceipt => 'Documents et reçu';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty =>
      'Rien pour l\'instant. Les nouvelles de vos livraisons, commandes et offres apparaîtront ici.';

  @override
  String get notificationsMarkAllRead => 'Tout marquer lu';

  @override
  String get notificationsOpenError => 'Could not load your notifications.';

  @override
  String get notificationsPrefTitle => 'Offres et actualités';

  @override
  String get notificationsPrefSub =>
      'Bons plans, conseils et nouveautés. Les mises à jour de livraison et de commande arrivent toujours.';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get notificationChannelMessagesDesc =>
      'Nouveaux messages des acheteurs et vendeurs.';

  @override
  String get notificationChannelShipping => 'Livraisons';

  @override
  String get notificationChannelShippingDesc =>
      'Statut, prix et étapes de votre colis.';

  @override
  String get notificationChannelOrders => 'Commandes';

  @override
  String get notificationChannelOrdersDesc =>
      'Paiements, expédition et livraison de vos commandes.';

  @override
  String get notificationChannelAnnouncements => 'Actualités et offres';

  @override
  String get notificationChannelAnnouncementsDesc =>
      'Annonces, bons plans et messages de Mambanda.';

  @override
  String get notifKindListing => 'Votre annonce';

  @override
  String get notifKindFromMambanda => 'De Mambanda';

  @override
  String get notifKindUpdate => 'Mise à jour';

  @override
  String get notifActionChat => 'Ouvrir la discussion';

  @override
  String get notifActionTrack => 'Suivre le colis';

  @override
  String get notifActionOrder => 'Voir la commande';

  @override
  String get notifActionListing => 'Voir l\'annonce';

  @override
  String get notifActionLink => 'Ouvrir le lien';

  @override
  String get notifActionOpen => 'Ouvrir';

  @override
  String get backAgainToExit => 'Appuyez encore sur Retour pour quitter';

  @override
  String get deleteAccountWarning =>
      'Votre profil, vos paramètres, vos favoris et vos annonces seront supprimés. L\'historique des expéditions et les conversations sont conservés à des fins de sécurité et d\'audit.';

  @override
  String deleteAccountSendsTo(String email) {
    return 'Nous enverrons un lien de confirmation à $email. La suppression n\'a lieu qu\'une fois ce lien ouvert.';
  }

  @override
  String get deleteAccountReason => 'Raison du départ (facultatif)';

  @override
  String get deleteAccountContinue => 'Envoyer la confirmation';

  @override
  String get deleteAccountSent =>
      'Consultez vos e-mails pour confirmer la suppression.';

  @override
  String get deleteAccountFailed =>
      'Impossible de lancer la suppression. Veuillez réessayer.';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteAccountIrreversible => 'Cette action est irréversible.';

  @override
  String get authEmailUndeliverable =>
      'Nous n\'avons pas pu envoyer l\'e‑mail de confirmation pour le moment. Le problème vient de chez nous — vous pouvez continuer avec Google, ou réessayer dans quelques minutes.';

  @override
  String get authInvalidCredentials => 'E‑mail ou mot de passe incorrect.';

  @override
  String get authWeakPassword =>
      'Ce mot de passe est trop faible. Utilisez au moins 8 caractères.';

  @override
  String get authEmailInvalid => 'Cette adresse e‑mail ne semble pas valide.';

  @override
  String get authLinkExpired =>
      'Ce lien a expiré ou a déjà été utilisé. Veuillez en demander un nouveau.';

  @override
  String get authGenericFailure =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get sellerDashAnalytics => 'Statistiques';

  @override
  String get priceNegotiable => 'Prix à négocier';

  @override
  String priceNegotiableAmount(String price) {
    return '$price · à négocier';
  }

  @override
  String get createPriceOptionalLabel => 'Prix (FCFA) — facultatif';

  @override
  String get createPriceNegotiableHelper =>
      'Les acheteurs le voient comme votre prix de départ, à négocier. Laissez vide pour afficher seulement « Prix à négocier ».';

  @override
  String get priceOnRequest => 'Sur demande';

  @override
  String get priceFree => 'Gratuit';

  @override
  String priceFrom(String price) {
    return 'À partir de $price';
  }

  @override
  String pricePerHour(String price) {
    return '$price/h';
  }

  @override
  String pricePerDay(String price) {
    return '$price/jour';
  }

  @override
  String get listingKindProduct => 'Produit';

  @override
  String get listingKindService => 'Service';

  @override
  String get listingKindJob => 'Emploi';

  @override
  String get createKindLabel => 'Que publiez-vous ?';

  @override
  String get createKindProductHint =>
      'Un objet physique que vous remettrez ou livrerez.';

  @override
  String get createKindServiceHint =>
      'Un travail que vous effectuez — réparations, beauté, cours, transport.';

  @override
  String get createKindJobHint => 'Un poste que vous souhaitez pourvoir.';

  @override
  String get createCategoryAutoPicked =>
      'Choisie d\'après le type ci-dessus. Touchez pour en préciser une.';

  @override
  String get createPriceModeLabel => 'Tarification';

  @override
  String get priceModeFixed => 'Prix fixe';

  @override
  String get priceModeFromLabel => 'À partir de';

  @override
  String get priceModeHourly => 'Par heure';

  @override
  String get priceModeDaily => 'Par jour';

  @override
  String get createPhotos => 'Photos';

  @override
  String get createPhotosOptional =>
      'Facultatif pour les services et les emplois.';

  @override
  String get createLocationHelperService =>
      'Où vous intervenez, pour que les acheteurs proches vous trouvent.';

  @override
  String get chatReportMessage => 'Signaler le message';

  @override
  String get chatHeldLabel => 'En cours de vérification — pas encore remis';

  @override
  String get chatRejectedLabel => 'Non remis';

  @override
  String get chatAskReview => 'Demander un réexamen';

  @override
  String get chatReviewRequested => 'Réexamen demandé';

  @override
  String get chatAppealTitle => 'Demander un réexamen';

  @override
  String get chatAppealBody =>
      'Une personne de notre équipe va réexaminer ce message. Ajoutez ce qui peut l’expliquer (facultatif).';

  @override
  String get chatAppealHint => 'Expliquez le contexte (facultatif)';

  @override
  String get chatAppealSend => 'Envoyer la demande';

  @override
  String get chatAppealSent => 'Merci — nous allons le réexaminer.';

  @override
  String get chatAppealError => 'Impossible d’envoyer la demande. Réessayez.';

  @override
  String get chatScreeningNotice =>
      'Les messages sont vérifiés automatiquement pour vous protéger des arnaques.';

  @override
  String get chatScreeningLearnMore => 'En savoir plus';

  @override
  String get hubNeedsChangesTitle => 'À corriger';

  @override
  String get hubNeedsChangesBody => 'Masquée jusqu’à sa mise à jour :';

  @override
  String get hubFixNow => 'Corriger';

  @override
  String get hubHiddenByTeam =>
      'Masquée par Mambanda. Contactez le support pour en savoir plus.';

  @override
  String get listingReviewLive =>
      'Merci ! Votre annonce est de nouveau en ligne.';

  @override
  String get listingReviewStill => 'Enregistré, mais encore à corriger :';

  @override
  String get createDetailsTitle => 'Détails';

  @override
  String get createDetailsHelp =>
      'Les acheteurs filtrent avec ces informations — plus vous en donnez, plus on vous trouve facilement.';

  @override
  String createDetailsMissing(String fields) {
    return 'Merci de renseigner : $fields';
  }

  @override
  String get createDetailsRequired => 'Obligatoire';

  @override
  String get createDetailsNumber => 'Entrez un nombre valide';

  @override
  String get detailsYes => 'Oui';

  @override
  String get homeAnnouncementClose => 'Fermer';

  @override
  String get walletTitle => 'Mon portefeuille';

  @override
  String get walletMenuSubtitle => 'Gains de parrainage et retraits';

  @override
  String get walletOpen => 'Ouvrir mon portefeuille';

  @override
  String get walletBalance => 'Solde';

  @override
  String get walletWithdraw => 'Retirer';

  @override
  String walletMinimum(String amount) {
    return 'Retrait minimum : $amount';
  }

  @override
  String walletRewardExplainer(String amount) {
    return 'Vous gagnez $amount chaque fois qu’un ami que vous avez invité termine son premier achat.';
  }

  @override
  String get walletRewardOff =>
      'Les récompenses de parrainage apparaîtront ici dès qu’elles seront activées.';

  @override
  String get walletWithdrawals => 'Retraits';

  @override
  String get walletStatusPaid => 'Envoyé';

  @override
  String get walletStatusRejected => 'Non envoyé — revenu sur votre solde';

  @override
  String get walletStatusRequested => 'Demandé — nous l’envoyons bientôt';

  @override
  String get walletHistory => 'Historique';

  @override
  String get walletEmpty =>
      'Rien pour l’instant. Invitez des amis pour commencer à gagner.';

  @override
  String get walletEntryReward => 'Récompense de parrainage';

  @override
  String get walletEntryMilestone => 'Bonus palier de parrainage';

  @override
  String get walletEntryCommission => 'Commission sur l\'abonnement d\'un ami';

  @override
  String get walletEntryWithdrawal => 'Retrait';

  @override
  String get walletEntryReversal => 'Retrait restitué';

  @override
  String get walletEntryAdjustment => 'Ajustement';

  @override
  String get walletWithdrawDone =>
      'Demande envoyée — vous serez notifié dès que l’argent part.';

  @override
  String get walletWithdrawHelp =>
      'Nous l’envoyons sur votre numéro mobile money, en général sous 24 h.';

  @override
  String get walletNumber => 'Numéro mobile money';

  @override
  String get walletAmount => 'Montant';

  @override
  String get walletWithdrawSubmit => 'Demander le retrait';

  @override
  String walletErrorMinimum(String amount) {
    return 'Le minimum est de $amount.';
  }

  @override
  String get walletErrorBalance => 'C’est plus que votre solde.';

  @override
  String get walletErrorNumber =>
      'Entrez un numéro mobile camerounais, ex. 677 12 34 56.';

  @override
  String get walletErrorGeneric =>
      'La demande n’a pas pu être envoyée. Réessayez.';

  @override
  String inviteEarn(String amount) {
    return 'Gagnez $amount pour chaque ami qui s\'inscrit avec votre code.';
  }

  @override
  String get navSell => 'Vendre';

  @override
  String get guestGateBody =>
      'C’est gratuit, et vos favoris, messages et commandes restent au même endroit.';

  @override
  String get sellSignInRequired =>
      'Connectez-vous pour vendre sur Mambanda Market.';

  @override
  String get messageSignInRequired => 'Connectez-vous pour écrire au vendeur.';

  @override
  String get guestAccountTitle => 'Votre compte Mambanda';

  @override
  String get guestAccountBody =>
      'Connectez-vous pour acheter, vendre, écrire aux vendeurs et suivre vos commandes.';

  @override
  String get guestWelcome => 'Bienvenue sur Mambanda Market 👋';

  @override
  String get messagesPickThread =>
      'Choisissez une conversation pour la lire ici.';

  @override
  String get shareLinkCopied =>
      'Lien copié. Collez-le où vous voulez pour le partager.';

  @override
  String get shopShare => 'Partager la boutique';

  @override
  String shopShareSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles sur Mambanda Market',
      one: '1 article sur Mambanda Market',
      zero: 'Boutique sur Mambanda Market',
    );
    return '$_temp0';
  }

  @override
  String get shopShareFailed =>
      'Impossible de partager cette boutique. Réessayez.';

  @override
  String get searchShops => 'Boutiques';

  @override
  String get backToTop => 'Retour en haut';

  @override
  String shopItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
      zero: 'Aucun article',
    );
    return '$_temp0';
  }

  @override
  String get locationDeniedWeb =>
      'La localisation est bloquée pour ce site. Autorisez-la depuis l’icône à côté de l’adresse web, puis réessayez.';

  @override
  String get shareCopyManualTitle => 'Copiez ce lien pour le partager';

  @override
  String get detailCategory => 'Catégorie';

  @override
  String get detailWarranty => 'Garantie vendeur';

  @override
  String detailInStock(int count) {
    return 'En stock : $count';
  }

  @override
  String detailShowAllDetails(int count) {
    return 'Voir les $count détails';
  }

  @override
  String get detailShowFewerDetails => 'Voir moins';

  @override
  String get detailHighlights => 'Points forts';

  @override
  String get detailBySeller => 'Détails fournis par le vendeur.';

  @override
  String get detailDescription => 'Description';

  @override
  String get detailShowMore => 'Voir plus';

  @override
  String get detailShowLess => 'Voir moins';

  @override
  String get detailNoDescriptionYet =>
      'Le vendeur n\'a pas ajouté de description.';

  @override
  String get detailNegotiableChip => 'Négociable';

  @override
  String get detailDeliveryQuote => 'Livraison : demandez un devis Mambanda';

  @override
  String get detailBuyerTipsTitle => 'Avant de payer';

  @override
  String detailBuyerTipsMore(int count) {
    return 'Voir les conseils ($count)';
  }

  @override
  String get tipDefault1 => 'Voyez et testez l\'article avant de payer.';

  @override
  String get tipDefault2 =>
      'Rencontrez-vous dans un lieu public fréquenté, en journée.';

  @override
  String get tipDefault3 =>
      'N\'envoyez jamais d\'acompte par Mobile Money à quelqu\'un que vous n\'avez pas rencontré.';

  @override
  String get tipProtected =>
      'Achat protégé : payez dans l\'application, jamais en dehors.';

  @override
  String get ctaQuote => 'Demander un devis';

  @override
  String get ctaApply => 'Postuler';

  @override
  String get ctaVisit => 'Demander une visite';

  @override
  String get sellerPrivate => 'Particulier';

  @override
  String get sellerShop => 'Boutique';

  @override
  String get sellerShopVerified => 'Boutique vérifiée';

  @override
  String get sellerBusinessVerified => 'Entreprise vérifiée';

  @override
  String sellerListings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annonces',
      one: '1 annonce',
    );
    return '$_temp0';
  }

  @override
  String sellerMemberSince(String monthYear) {
    return 'Membre depuis $monthYear';
  }

  @override
  String get sellerNew => 'Nouveau sur Mambanda';

  @override
  String sellerReviews(String avg, int count) {
    return '$avg · $count avis';
  }

  @override
  String get sellerViewShop => 'Voir la boutique';

  @override
  String get priceNegShort => 'nég.';

  @override
  String priceFromShort(String price) {
    return 'Dès $price';
  }

  @override
  String get createWhatTitle => 'Que vendez-vous ?';

  @override
  String createKindLine(String kind) {
    return '$kind · modifier';
  }

  @override
  String categoryPickerSomethingElse(String name) {
    return 'Autre chose dans $name';
  }

  @override
  String createPhotoCount(int count, int max) {
    return '$count/$max';
  }

  @override
  String createPhotoMax(int max) {
    return 'Vous pouvez ajouter jusqu\'à $max photos.';
  }

  @override
  String get createCoverBadge => 'Couverture';

  @override
  String get createCoverHint => 'La 1re photo sert de couverture.';

  @override
  String createPhotoTipsTitle(int count) {
    return 'Photos qui font vendre ($count)';
  }

  @override
  String createPhotoMin(int count) {
    return 'Ce type d\'annonce marche mieux avec au moins $count photos.';
  }

  @override
  String createDetailsProgress(int done, int total) {
    return '$done sur $total renseignés · les acheteurs filtrent avec';
  }

  @override
  String createDetailsMore(int count) {
    return 'Plus de détails (facultatif) · $count';
  }

  @override
  String get createDetailsRecommended => 'recommandé';

  @override
  String get createConditionPick => 'Choisissez l\'état';

  @override
  String createTitleSuggestion(String title) {
    return 'Titre suggéré : $title';
  }

  @override
  String get createTitleUse => 'Utiliser';

  @override
  String get createTitleUsed => 'Titre remplacé';

  @override
  String get createUndo => 'Annuler';

  @override
  String get createDescPrompts => 'Les acheteurs demandent souvent :';

  @override
  String createPriceLabelCustom(String label) {
    return '$label (FCFA)';
  }

  @override
  String createPriceCheck(String price) {
    return '$price pour cet article, c\'est bien ça ?';
  }

  @override
  String get createPriceCheckYes => 'Oui, publier';

  @override
  String get createPriceCheckFix => 'Corriger le prix';

  @override
  String get createLocationLabel => 'Quartier, ville';

  @override
  String get createLocationExample => 'ex. Bonamoussadi, Douala';

  @override
  String createEditNewDetails(String category) {
    return 'Nouveau : les annonces $category ont maintenant des détails. Remplissez-les pour apparaître dans les filtres.';
  }

  @override
  String get shareMenuTitle => 'Partager l\'annonce';

  @override
  String get shareCopyLink => 'Copier le lien';

  @override
  String get shareCopied => 'Lien copié';

  @override
  String get shareWhatsApp => 'Envoyer sur WhatsApp';

  @override
  String get shareFacebook => 'Partager sur Facebook';

  @override
  String get shareMoreOptions => 'Plus d\'options…';

  @override
  String get momoWaitingTitle => 'En attente de votre validation';

  @override
  String get momoWaitingBody =>
      'Validez la demande MTN MoMo sur votre téléphone (ou composez *126#). Cette page se met à jour toute seule.';

  @override
  String get momoPaid => 'Paiement reçu.';

  @override
  String momoFailed(String reason) {
    return 'Le paiement n\'a pas abouti : $reason';
  }

  @override
  String get shipCarriersTitle => 'Sociétés de livraison';

  @override
  String get shipCarriersIntro =>
      'Réservez directement auprès d\'une société de livraison vérifiée.';

  @override
  String shipCarrierRiders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livreurs disponibles',
      one: '1 livreur disponible',
      zero: 'Aucun livreur libre pour le moment',
    );
    return '$_temp0';
  }

  @override
  String shipCarrierEtaHours(int min, int max) {
    return '$min–$max h';
  }

  @override
  String get shipCarrierBestPrice => 'Meilleur prix';

  @override
  String shipCarrierBooked(String name) {
    return 'Réservé avec $name. Elle va confirmer sous peu.';
  }

  @override
  String get shipCarrierUnavailable =>
      'Cette société ne peut plus prendre ce trajet. Choisissez une autre option.';

  @override
  String get shipSummaryCarrier => 'Société de livraison';

  @override
  String get chatRiderLabel => '🛵 Livreur';

  @override
  String get chatCourierTitle => 'Votre livraison';

  @override
  String get chatCourierHouse => 'Mambanda Livraison';

  @override
  String get chatCourierCompany => 'Société de livraison';

  @override
  String chatCourierPromise(String date) {
    return 'Prévu d\'ici le $date';
  }

  @override
  String chatCourierDeliveredOn(String date) {
    return 'Livré le $date';
  }

  @override
  String chatCourierLastPlace(String place) {
    return 'Dernière position : $place';
  }

  @override
  String get chatCourierTrack => 'Suivre';

  @override
  String get chatCourierCall => 'Appeler';

  @override
  String get chatCourierProduct => 'Produit';

  @override
  String get chatCourierNoContact =>
      'Cette société n\'a pas encore indiqué de numéro. Suivez la livraison ou écrivez-nous ici.';

  @override
  String get payDeliveryTitle => 'Livraison';

  @override
  String get payBadgeCheapest => 'Le moins cher';

  @override
  String get payBadgeFastest => 'Le plus rapide';

  @override
  String get payEtaSameDay => 'Le jour même';

  @override
  String payEtaDays(int min, int max) {
    return '$min à $max jours';
  }

  @override
  String get payEtaSeller => 'À convenir avec le vendeur';

  @override
  String get payDeliveryArea => 'Quartier (pour un prix de livraison exact)';

  @override
  String get payDeliveryAreaNone => 'Pas dans la liste';

  @override
  String get payDeliveryLoading => 'Calcul des prix de livraison…';

  @override
  String get payDeliverySellerOnly =>
      'La livraison Mambanda n\'est pas encore tarifée pour cette adresse : le vendeur livre.';

  @override
  String get payMethodCash => 'Espèces à la livraison';

  @override
  String get payProtectMomo =>
      'Mambanda garde votre argent jusqu\'à ce que vous confirmiez que la commande est arrivée comme décrite. Un souci ? Ouvrez un litige avant le versement.';

  @override
  String get payProtectCash =>
      'Vous payez le livreur à la livraison. Les commandes en espèces ne sont pas protégées par Mambanda.';

  @override
  String get payProtectDirect => 'Cette boutique est payée dès votre paiement.';

  @override
  String get checkoutDeliveryLine => 'Livraison';

  @override
  String get checkoutOrderCod => 'Commander, payer à la livraison';

  @override
  String get checkoutCodPlaced =>
      'Commande passée. Payez le livreur en espèces à l\'arrivée.';

  @override
  String get moneyTitle => 'Votre argent';

  @override
  String get moneyHeldTitle => 'Gardé par Mambanda';

  @override
  String moneyHeldBody(int days) {
    return 'Le vendeur voit que vous avez payé, mais ne peut pas toucher l\'argent avant votre confirmation ou la fin du délai de $days jours après livraison.';
  }

  @override
  String get moneyFrozenTitle => 'Gelé, litige ouvert';

  @override
  String get moneyFrozenBody =>
      'Personne n\'est payé pendant que notre équipe examine la situation. Réponse sous 48 h dans votre chat support.';

  @override
  String get moneyReleasedTitle => 'Versé au vendeur';

  @override
  String get moneyReleasedBody =>
      'Merci d\'avoir confirmé. Le vendeur a été payé.';

  @override
  String get moneyCashTitle => 'Paiement à la livraison';

  @override
  String moneyCashBody(String amount) {
    return 'Vous payez $amount en espèces au livreur. Les commandes en espèces ne sont pas protégées par Mambanda.';
  }

  @override
  String moneyAutoRelease(String date) {
    return 'Versé automatiquement au vendeur le $date, sauf si vous ouvrez un litige.';
  }

  @override
  String get stepWaitingPayment => 'En attente de paiement';

  @override
  String get stepPaid => 'Payé';

  @override
  String get stepPaidCash => 'Commandé, espèces à la livraison';

  @override
  String get stepPacking => 'Préparation par le vendeur';

  @override
  String get stepPackingBody => 'Le vendeur la prépare pour le livreur';

  @override
  String get stepOnTheWay => 'En route';

  @override
  String get stepDelivered => 'Livrée';

  @override
  String stepDeliveredBody(int days) {
    return 'Confirmez sous $days jours, sinon le paiement est versé automatiquement';
  }

  @override
  String get stepReleased => 'Versé au vendeur';

  @override
  String get stepReleasedBody => 'Le vendeur est payé après commission';

  @override
  String get stepCashPaid => 'Payé en espèces';

  @override
  String get orderReleaseCta => 'C\'est arrivé, verser le paiement';

  @override
  String get orderDisputeCta => 'Il y a un problème';

  @override
  String get orderOpenSupportChat => 'Ouvrir le chat support';

  @override
  String get disputeTitle => 'Quel est le problème ?';

  @override
  String get disputeNotArrived => 'Jamais arrivé';

  @override
  String get disputeNotAsDescribed => 'Pas conforme à la description';

  @override
  String get disputeDamaged => 'Arrivé endommagé';

  @override
  String get disputeWrongItem => 'Mauvais article';

  @override
  String get disputeOther => 'Autre chose';

  @override
  String get disputeDetailsHint => 'Dites-nous en plus (facultatif)';

  @override
  String get disputeSubmit => 'Geler le paiement et contacter Mambanda';

  @override
  String get disputeOpened =>
      'Paiement gelé. Nous vous répondrons dans le chat support.';

  @override
  String get salesTitle => 'Ventes';

  @override
  String get salesOpen => 'Ventes et retraits';

  @override
  String get salesRangeWeek => 'Semaine';

  @override
  String get salesRangeMonth => 'Mois';

  @override
  String get salesRangeAll => 'Tout';

  @override
  String get salesAvailable => 'Disponible';

  @override
  String get salesAvailableHint => 'FCFA · prêt à retirer';

  @override
  String get salesHeld => 'En attente';

  @override
  String salesHeldHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'FCFA · $count commandes en cours',
      one: 'FCFA · 1 commande en cours',
      zero: 'FCFA · rien en cours',
    );
    return '$_temp0';
  }

  @override
  String get salesWithdrawCta => 'Retirer vers MoMo';

  @override
  String salesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes',
      one: '1 commande',
    );
    return '$_temp0';
  }

  @override
  String get salesStateHeld => 'En attente';

  @override
  String get salesStateReleased => 'Versé';

  @override
  String get salesStateFrozen => 'Litige';

  @override
  String get salesStateRefunded => 'Remboursé';

  @override
  String get salesStateCash => 'Espèces';

  @override
  String get salesStateUnpaid => 'Non payé';

  @override
  String salesFootnote(String percent) {
    return 'Commission de $percent % par vente, affichée sur chaque commande. La livraison Mambanda est payée au livreur et n\'est jamais comptée dans votre vente.';
  }

  @override
  String get salesEmpty => 'Aucune vente sur cette période.';

  @override
  String get salesLoadError =>
      'Impossible de charger vos ventes. Tirez pour réessayer.';

  @override
  String get withdrawTitle => 'Retrait';

  @override
  String withdrawAvailable(String amount) {
    return 'Disponible : $amount';
  }

  @override
  String get withdrawAll => 'Tout';

  @override
  String get withdrawFee => 'Frais de transfert';

  @override
  String get withdrawYouReceive => 'Vous recevez';

  @override
  String withdrawRules(String limit, int hours) {
    return 'Les retraits de plus de $limit par jour sont vérifiés d\'abord par notre équipe. Un nouveau numéro attend $hours h.';
  }

  @override
  String withdrawCta(String amount) {
    return 'Retirer $amount';
  }

  @override
  String get withdrawAddNumber => 'Ajouter un numéro MoMo';

  @override
  String get withdrawNumberLabel => 'Numéro mobile money';

  @override
  String get withdrawSaveNumber => 'Enregistrer le numéro';

  @override
  String withdrawNumberChecked(String name) {
    return 'Titulaire : $name · vérifié par MTN';
  }

  @override
  String get withdrawNumberUnchecked =>
      'Non vérifié par MTN : notre équipe confirme le retrait';

  @override
  String withdrawNumberWaiting(String date) {
    return 'Nouveau numéro : utilisable dès le $date';
  }

  @override
  String get withdrawOrangeNote =>
      'Les retraits Orange Money sont envoyés par notre équipe.';

  @override
  String withdrawSentTitle(String amount) {
    return '$amount en route';
  }

  @override
  String withdrawSentBody(String ref) {
    return 'Arrive généralement en quelques minutes. Référence $ref.';
  }

  @override
  String get withdrawQueuedTitle => 'Retrait demandé';

  @override
  String withdrawQueuedReview(String ref) {
    return 'Notre équipe le vérifie d\'abord, en général le jour même. Référence $ref.';
  }

  @override
  String withdrawQueuedHold(String date, String ref) {
    return 'Il part à la fin de la période d\'attente de votre nouveau numéro ($date). Référence $ref.';
  }

  @override
  String get withdrawBack => 'Retour aux ventes';

  @override
  String withdrawTooLow(String amount) {
    return 'Le retrait minimum est de $amount';
  }

  @override
  String get withdrawTooHigh => 'C\'est plus que votre solde disponible';

  @override
  String get withdrawNoNumber => 'Ajoutez un numéro pour retirer';

  @override
  String get orderCashReceived => 'Espèces reçues';

  @override
  String get orderCashReceivedDone => 'Enregistré. La commande est terminée.';

  @override
  String get boostSponsored => 'Sponsorisé';

  @override
  String get homeFeatured => 'À la une';

  @override
  String get coinsTitle => 'Pièces';

  @override
  String coinsCount(Object count) {
    return '$count pièces';
  }

  @override
  String get coinsCardHelp =>
      'Pour les boosts. Les pièces ne s\'encaissent pas.';

  @override
  String get coinsTopUp => 'Recharger';

  @override
  String get coinsBoostListing => 'Booster une annonce';

  @override
  String coinsMyBoosts(Object count) {
    return 'Mes boosts ($count)';
  }

  @override
  String get earningsTitle => 'Gains';

  @override
  String earningsHelp(String amount) {
    return 'Parrainages et ventes. Retrait MoMo dès $amount.';
  }

  @override
  String get earningsToCoins => 'Convertir en pièces';

  @override
  String get walletRecent => 'Récent';

  @override
  String get coinsEntryTopup => 'Recharge';

  @override
  String get coinsEntryBoost => 'Boost';

  @override
  String get coinsEntryRefund => 'Jours de boost non utilisés rendus';

  @override
  String get coinsEntryConvert => 'Depuis vos gains';

  @override
  String get coinsEntryBonus => 'Bonus de Mambanda';

  @override
  String get coinsEntryAdjust => 'Correction';

  @override
  String get earningsEntryConvert => 'Converti en pièces';

  @override
  String get convertTitle => 'Convertir vos gains en pièces';

  @override
  String convertHelp(String percent) {
    return 'Vous recevez $percent % de pièces en plus qu\'en les achetant. C\'est définitif, et les pièces ne s\'encaissent pas.';
  }

  @override
  String get convertAmount => 'Gains à convertir';

  @override
  String convertPreview(Object count) {
    return 'Vous recevez $count pièces';
  }

  @override
  String convertSubmit(Object count) {
    return 'Convertir en $count pièces';
  }

  @override
  String convertDone(Object count) {
    return '+$count pièces ajoutées';
  }

  @override
  String convertErrorMinimum(String amount) {
    return 'Saisissez au moins $amount';
  }

  @override
  String get topUpTitle => 'Recharger des pièces';

  @override
  String get topUpPick =>
      'Choisissez un pack. Les plus grands ont des pièces en bonus.';

  @override
  String topUpBonus(Object count) {
    return '+$count en bonus';
  }

  @override
  String get topUpPayWith => 'Payer avec';

  @override
  String get topUpNumber => 'Numéro à débiter';

  @override
  String topUpPay(String amount) {
    return 'Payer $amount';
  }

  @override
  String get topUpOrangeSoon => 'Bientôt';

  @override
  String get topUpApproveTitle => 'Validez sur votre téléphone';

  @override
  String topUpApproveBody(String method) {
    return 'Composez *126# ou ouvrez la demande $method et saisissez votre code. Les pièces arrivent dès que le paiement passe.';
  }

  @override
  String get topUpLeave =>
      'Vous pouvez quitter cet écran : les pièces arriveront quand même.';

  @override
  String topUpDone(Object count) {
    return '+$count pièces';
  }

  @override
  String topUpReceipt(String receipt) {
    return 'Le reçu $receipt est dans vos notifications.';
  }

  @override
  String get topUpSandbox => 'Mode test : aucun argent n\'a été débité.';

  @override
  String get topUpFailed => 'Le paiement n\'est pas passé';

  @override
  String get topUpTryAgain => 'Réessayer';

  @override
  String get topUpBackToWallet => 'Retour au portefeuille';

  @override
  String get topUpErrorNumber => 'Saisissez un numéro MTN MoMo valide';

  @override
  String get boostTitle => 'Booster une annonce';

  @override
  String get boostChange => 'Changer';

  @override
  String get boostPickListing => 'Choisissez une de vos annonces en ligne';

  @override
  String get boostNoListings =>
      'Vous n\'avez pas encore d\'annonce en ligne à booster.';

  @override
  String get boostWhere => 'Où doit-elle apparaître ?';

  @override
  String get boostKindTopSearch => 'En tête de recherche';

  @override
  String get boostKindTopSearchDesc =>
      'En premier dans sa catégorie et les recherches';

  @override
  String get boostKindHome => 'À la une de l\'accueil';

  @override
  String get boostKindHomeDesc => 'Dans la rangée « À la une » de l\'accueil';

  @override
  String get boostKindHighlight => 'Mise en avant';

  @override
  String get boostKindHighlightDesc =>
      'Bordure et badge citron partout où elle apparaît';

  @override
  String boostPerDay(Object count) {
    return '$count pièces/jour';
  }

  @override
  String get boostHowLong => 'Combien de temps ?';

  @override
  String boostDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get boostEstViews => 'Vues supplémentaires estimées';

  @override
  String get boostShownTo => 'Montrée à';

  @override
  String boostShownToCity(String city) {
    return 'Acheteurs à $city';
  }

  @override
  String get boostShownToAll => 'Tous les acheteurs';

  @override
  String get boostCoinsAfter => 'Vos pièces après';

  @override
  String boostShortBy(Object count) {
    return 'il manque $count';
  }

  @override
  String get boostFinePrint =>
      'Les annonces boostées portent une petite mention « Sponsorisé ». Si l\'annonce est retirée ou refusée, les jours non utilisés reviennent en pièces.';

  @override
  String boostBuy(Object count) {
    return 'Booster pour $count pièces';
  }

  @override
  String boostNeedTopUp(Object count) {
    return 'Il faut $count pièces · Recharger';
  }

  @override
  String get boostExtends => 'Déjà boostée : cela ajoute des jours.';

  @override
  String get boostResultsTitle => 'Résultats du boost';

  @override
  String get boostStateLive => 'En cours';

  @override
  String get boostStatePaused => 'En pause · jours conservés';

  @override
  String get boostStateEnded => 'Terminé';

  @override
  String boostDayOf(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String boostEndsOn(String date) {
    return 'fin le $date';
  }

  @override
  String get boostStatViews => 'Vues';

  @override
  String get boostStatChats => 'Discussions';

  @override
  String get boostStatOrders => 'Commandes';

  @override
  String boostVsUsual(String times) {
    return '$times× la normale';
  }

  @override
  String get boostViewsPerDay => 'Vues par jour';

  @override
  String get boostViewsNote =>
      'Citron = jours boostés. Seules les vraies personnes comptent, pas les robots.';

  @override
  String get boostPause => 'Pause';

  @override
  String get boostResume => 'Reprendre';

  @override
  String get boostExtend => 'Prolonger';

  @override
  String get boostExtendTitle => 'Ajouter des jours';

  @override
  String boostRefunded(Object count) {
    return '$count pièces remboursées';
  }

  @override
  String get boostUnavailable => 'Les boosts ne sont pas encore disponibles.';

  @override
  String get boostListingInactive =>
      'Seule une annonce en ligne peut être boostée.';

  @override
  String get boostEnded => 'Ce boost est terminé.';

  @override
  String get boostNone =>
      'Aucun boost pour l\'instant. Boostez une annonce pour la montrer à plus d\'acheteurs.';

  @override
  String get sellerDashBoost => 'Booster';

  @override
  String get addrPickTitle => 'Choisir un lieu';

  @override
  String get addrPickToTitle => 'Où livrer ?';

  @override
  String get addrPickFromTitle => 'Où se trouve le colis ?';

  @override
  String get addrSearchHint => 'Quartier, rue ou repère';

  @override
  String get addrUseMyLocation => 'Utiliser ma position';

  @override
  String get addrLocating => 'Localisation…';

  @override
  String get addrLocationFailed =>
      'Position introuvable. Cherchez plutôt le lieu.';

  @override
  String get addrSaved => 'Adresses enregistrées';

  @override
  String get addrNoResults =>
      'Rien trouvé. Essayez une autre orthographe ou un repère proche.';

  @override
  String addrSuggest(String name) {
    return 'Absent ? Proposer « $name »';
  }

  @override
  String get addrSuggested =>
      'Merci. Nous l\'ajouterons après une vérification.';

  @override
  String get addrMovePin =>
      'Déplacez la carte pour mettre l\'épingle sur la porte';

  @override
  String get addrFinding => 'Recherche du lieu…';

  @override
  String get addrStreet => 'Rue (facultatif)';

  @override
  String get addrDetails => 'Indications pour le livreur';

  @override
  String get addrDetailsHint => 'Derrière la station Total, portail bleu';

  @override
  String get addrSaveAs => 'Enregistrer comme';

  @override
  String get addrHome => 'Maison';

  @override
  String get addrWork => 'Travail';

  @override
  String get addrShop => 'Boutique';

  @override
  String get addrDontSave => 'Ne pas enregistrer';

  @override
  String get addrUseThis => 'Utiliser ce lieu';

  @override
  String get addrChange => 'Changer';

  @override
  String get addrBookTitle => 'Mes adresses';

  @override
  String get addrBookSubtitle => 'Maison, travail et autres lieux de livraison';

  @override
  String get addrAdd => 'Ajouter une adresse';

  @override
  String get addrEmpty =>
      'Aucune adresse enregistrée. Enregistrez Maison ou Travail et les prix de livraison s\'affichent en un geste.';

  @override
  String get addrDefault => 'Par défaut';

  @override
  String get addrMakeDefault => 'Définir par défaut';

  @override
  String get addrEdit => 'Modifier';

  @override
  String get addrDelete => 'Supprimer';

  @override
  String get addrDeleteConfirm => 'Supprimer cette adresse ?';

  @override
  String get addrCancel => 'Annuler';

  @override
  String get addrSaveFailed =>
      'Impossible d\'enregistrer l\'adresse. Réessayez.';

  @override
  String get addrShopPickupTitle => 'Adresse de retrait de la boutique';

  @override
  String get addrShopPickupHint => 'Où les livreurs récupèrent vos commandes';

  @override
  String get addrShopPickupNotSet =>
      'Non définie : les acheteurs ne voient que votre ville';

  @override
  String get addrShopPickupSaved => 'Adresse de retrait enregistrée';

  @override
  String get addrOffline =>
      'La carte a besoin d\'une connexion. Vous pouvez quand même chercher.';

  @override
  String shipFromShop(String place) {
    return 'Boutique du vendeur · $place';
  }

  @override
  String get shipFromSeller => 'Chez le vendeur';

  @override
  String get shipChooseTo => 'Choisir la destination';

  @override
  String get shipChooseFrom => 'Choisir le point de départ';

  @override
  String get shipOptionsTitle => 'Options de livraison';

  @override
  String get shipOptionsIntro =>
      'Le prix se paie à la livraison. Le délai est un engagement du transporteur.';

  @override
  String get shipBadgeRecommended => 'Recommandé';

  @override
  String get shipBadgeCheapest => 'Le moins cher';

  @override
  String get shipBadgeFastest => 'Le plus rapide';

  @override
  String get shipBadgeSellerCourier => 'Livreur du vendeur';

  @override
  String shipDiscountLine(String label, String amount) {
    return '$label : −$amount';
  }

  @override
  String shipItemLine(String item, String size) {
    return '$item · $size';
  }

  @override
  String get shipEditItem => 'Changer l\'article ou la taille';

  @override
  String get shipManualOption => 'Demander un prix au service';

  @override
  String get shipNoPriceYet =>
      'Pas encore de prix immédiat pour ce trajet. Le service répond dans la discussion, en général dans l\'heure.';

  @override
  String get shipReceiverTitle => 'Qui réceptionne';

  @override
  String get shipReceiverNameLabel => 'Nom de la personne qui réceptionne';

  @override
  String get shipReceiverPhoneLabel =>
      'Téléphone de la personne qui réceptionne';

  @override
  String get shipRiderDirectionsLabel => 'Indications pour le livreur';

  @override
  String get shipRiderDirectionsHint =>
      'Facultatif : couleur du portail, étage, un repère proche';

  @override
  String get shipSenderTitle => 'Qui remet le colis';

  @override
  String get shipSellerContactTitle => 'Contact du vendeur (facultatif)';

  @override
  String get shipPickupDirectionsLabel => 'Indications à l’enlèvement';

  @override
  String get shipPickupDirectionsHint =>
      'Facultatif : nom de la boutique, numéro d’étal, un repère';

  @override
  String get shipDeliverTo => 'Livraison à';

  @override
  String get shipPickUpFrom => 'Enlèvement à';

  @override
  String get createPhotoTapToEdit =>
      'Touchez une photo pour la recadrer, la pivoter ou l’ajuster.';

  @override
  String get createPhotoEdit => 'Modifier la photo';

  @override
  String get createPhotoEditLoadFailed =>
      'Impossible d’ouvrir cette photo pour la modifier.';

  @override
  String get createPhotoEditHint =>
      'Touchez une photo pour la modifier. Maintenez et glissez pour changer l’ordre ; la première est la couverture.';

  @override
  String get createPreview => 'Aperçu';

  @override
  String get createPreviewNote =>
      'Voici comment les acheteurs verront votre annonce.';

  @override
  String get createPreviewBack => 'Retour à l’édition';

  @override
  String get createPreviewPublish => 'Publier';

  @override
  String get createShowExample => 'Voir un bon exemple';

  @override
  String get exampleTitle => 'Une bonne annonce';

  @override
  String exampleIntro(String category) {
    return 'À quoi ressemble une bonne annonce dans $category, à côté de la vôtre.';
  }

  @override
  String get exampleIntroGeneric =>
      'À quoi ressemble une bonne annonce, à côté de la vôtre.';

  @override
  String get exampleGood => 'Exemple';

  @override
  String get exampleYours => 'Votre brouillon';

  @override
  String get exampleNotYet => 'Pas encore rempli';

  @override
  String get examplePrice => 'Prix';

  @override
  String get photoEditorCrop => 'Recadrer et pivoter';

  @override
  String get photoEditorAdjust => 'Luminosité et contraste';

  @override
  String get photoEditorAi => 'Retouche IA';

  @override
  String get photoEditorRemoveBg => 'Supprimer l’arrière-plan';

  @override
  String get photoEditorEnhance => 'Améliorer';

  @override
  String get photoEditorComingSoon => 'Bientôt';

  @override
  String get photoEditorDone => 'Utiliser la photo';

  @override
  String get photoEditorFailed => 'Impossible d’enregistrer la photo modifiée.';

  @override
  String get shipPayTitle => 'Ce que vous paierez';

  @override
  String get shipPayItem => 'Article';

  @override
  String get shipPayDelivery => 'Livraison';

  @override
  String get shipPayItemAgreed => 'Selon l’accord avec le vendeur';

  @override
  String get shipPayTotalDoor => 'Total à la livraison';

  @override
  String get shipPayDoorNote =>
      'En espèces ou par MoMo au livreur, à l’arrivée. Rien à payer avant.';

  @override
  String get shipPayDoorNoteAgreed =>
      'À la livraison, vous payez au livreur la livraison et le prix convenu avec le vendeur. Rien à payer avant.';

  @override
  String get shipPayDeliveryLater =>
      'Le service confirme le prix de la livraison dans la discussion. Vous payez toujours l’article et la livraison ensemble, à l’arrivée.';

  @override
  String get shipWhenTitle => 'Quand vous payez';

  @override
  String get shipWhenNow => 'Maintenant : rien à payer';

  @override
  String get shipWhenPickup =>
      'Enlèvement : le livreur le récupère chez le vendeur';

  @override
  String shipWhenDoor(String amount) {
    return 'À la livraison : vous payez $amount et vérifiez l’article';
  }

  @override
  String get shipWhenDoorAgreed =>
      'À la livraison : vous payez la livraison et l’article, puis vous le vérifiez';

  @override
  String shipConfirmPayDoor(String amount) {
    return 'Confirmer · payer $amount à la livraison';
  }

  @override
  String get photoEditorApplyCrop => 'Recadrer';

  @override
  String get photoEditorRotateLeft => 'Pivoter à gauche';

  @override
  String get photoEditorRotateRight => 'Pivoter à droite';

  @override
  String get photoEditorAspectFree => 'Libre';

  @override
  String get photoEditorAspectSquare => 'Carré';

  @override
  String get photoEditorReset => 'Réinitialiser';

  @override
  String get photoEditorBrightness => 'Luminosité';

  @override
  String get photoEditorContrast => 'Contraste';

  @override
  String get exampleCoverCaption =>
      'Photo de couverture : un seul article, centré, fond clair et uni, lumière du jour.';

  @override
  String get shipPayItemDirect => 'Payé directement au vendeur';

  @override
  String get shipPayCashFee => 'Frais d’encaissement';

  @override
  String get shipPayDirectNote =>
      'Le livreur encaisse seulement la livraison. Payez le vendeur comme convenu avec lui. Mambanda ne peut pas rembourser un paiement fait hors de l’app.';

  @override
  String shipWhenDoorDeliveryOnly(String amount) {
    return 'À la livraison : vous payez $amount pour la livraison';
  }

  @override
  String get shipWayTitle => 'Comment voulez-vous payer l’article ?';

  @override
  String get shipWayDoor => 'À la livraison';

  @override
  String get shipWayDoorBody =>
      'En espèces ou par MoMo au livreur. Mambanda paie le vendeur ensuite.';

  @override
  String get shipWayDirect => 'Je paie le vendeur directement';

  @override
  String get shipWayDirectBody =>
      'Le livreur encaisse seulement la livraison. Mambanda ne peut pas rembourser un paiement fait hors de l’app.';

  @override
  String get payModeTitle => 'Être payé pour les livraisons';

  @override
  String get payModeHint =>
      'Comment les acheteurs paient les articles qu’un livreur leur apporte';

  @override
  String get payModeNotSet =>
      'Non défini : les acheteurs vous paient directement';

  @override
  String get payModeSelfShort => 'Les acheteurs vous paient directement';

  @override
  String payModeCollectsTo(String number) {
    return 'Mambanda encaisse pour vous · versé au $number';
  }

  @override
  String get payModeIntro =>
      'Les acheteurs éloignés ne commandent que s’ils savent comment payer. Choisissez comment vous recevez votre argent quand un livreur apporte votre produit.';

  @override
  String get payModeCollect => 'Mambanda encaisse pour moi';

  @override
  String get payModeCollectBody =>
      'Le livreur encaisse le prix de l’article chez l’acheteur. Mambanda vous l’envoie par mobile money sous 24 heures après la livraison.';

  @override
  String get payModeRecommended => 'Recommandé';

  @override
  String get payModeSelf => 'Je m’arrange moi-même';

  @override
  String get payModeSelfBody =>
      'Les acheteurs vous paient directement, avant ou à l’enlèvement. Le livreur encaisse seulement la livraison. Moins d’acheteurs commanderont.';

  @override
  String get payModeNumberLabel => 'Numéro MTN MoMo ou Orange Money';

  @override
  String get payModeNumberHelp =>
      'Où Mambanda envoie l’argent encaissé pour vous';

  @override
  String get payModeNumberKeep => 'Laissez vide pour garder ce numéro';

  @override
  String get payModeNameLabel => 'Nom du titulaire (facultatif)';

  @override
  String get payModeNumberRequired =>
      'Saisissez le numéro que Mambanda doit payer';

  @override
  String get payModeNumberInvalid =>
      'Ce n’est pas un numéro mobile MTN ou Orange';

  @override
  String get payModeSave => 'Enregistrer';

  @override
  String get payModeSaved => 'Paramètres de paiement enregistrés';

  @override
  String get payModeNudge =>
      'Laissez Mambanda encaisser pour vous : les acheteurs pourront payer à la livraison';

  @override
  String get sellerDeliveriesTitle => 'Commandes à livrer';

  @override
  String get sellerDeliveriesHint =>
      'Codes d’enlèvement et votre argent pour chaque livraison';

  @override
  String get sellerDeliveriesEmpty =>
      'Aucune livraison depuis votre boutique pour l’instant. Quand un acheteur en réserve une, elle apparaît ici avec son code d’enlèvement.';

  @override
  String get sellerDeliveryDoorChip => '💵 L’acheteur paie à la livraison';

  @override
  String get sellerDeliveryDirectChip => '🤝 L’acheteur vous paie directement';

  @override
  String get sellerDeliveryCodeLabel =>
      'Ne remettez l’article qu’au livreur qui montre ce code';

  @override
  String get sellerDeliveryItem => 'Prix de l’article';

  @override
  String get sellerDeliveryFee => 'Frais Mambanda';

  @override
  String get sellerDeliveryYouGet => 'Vous recevez';

  @override
  String get sellerDeliveryAfter => 'Versé sous 24 h après la livraison';

  @override
  String get sellerDeliveryDue => 'Livré : paiement en cours';

  @override
  String get sellerDeliveryPaid => 'Payé';

  @override
  String get sellerDeliveryCancelled => 'Non livré : rien n’est dû';

  @override
  String sellerDeliveryTo(String number) {
    return 'au $number';
  }

  @override
  String get sellerDeliveryNoCash => 'Ne prenez pas d’argent au livreur.';

  @override
  String get sellerDeliveryDirectNote =>
      'L’acheteur vous paie directement. Assurez-vous d’être payé avant de remettre l’article.';

  @override
  String get exampleFeed => 'Dans le fil';

  @override
  String get exampleNoCover => 'Pas encore de photo de couverture';

  @override
  String get subLoadError => 'Impossible de charger les formules';

  @override
  String get subUnavailableTitle => 'Les formules payantes arrivent bientôt';

  @override
  String subUnavailableBody(int count) {
    return 'Vous pouvez continuer à vendre gratuitement avec jusqu’à $count annonces actives.';
  }

  @override
  String get subContinue => 'Continuer';

  @override
  String get subContinueFree => 'Continuer avec la formule gratuite';

  @override
  String get subMonthly => 'Mensuel';

  @override
  String get subYearly => 'Annuel';

  @override
  String subPricePerMonth(String price) {
    return '$price / mois';
  }

  @override
  String subPerYear(String price) {
    return '$price par an, payé en une fois';
  }

  @override
  String subListingsUpTo(int count) {
    return 'Jusqu’à $count annonces actives';
  }

  @override
  String get subListingsUnlimited => 'Annonces actives illimitées';

  @override
  String subFreeAllowance(int count, int active) {
    return 'Sans formule : jusqu’à $count annonces actives. Vous en avez $active.';
  }

  @override
  String subCurrentPlan(String plan, String date) {
    return '$plan jusqu’au $date';
  }

  @override
  String get subCurrentHint =>
      'Payer la même formule ajoute du temps. Une autre formule la remplace dès aujourd’hui.';

  @override
  String subPay(String price) {
    return 'Payer $price avec MTN MoMo';
  }

  @override
  String get subApproveBody =>
      'Composez *126# ou ouvrez la demande MTN MoMo et saisissez votre code. Votre formule démarre dès que le paiement passe.';

  @override
  String subPayOrange(String price) {
    return 'Payer $price avec Orange Money';
  }

  @override
  String get subApproveBodyOrange =>
      'Validez la demande Orange Money sur votre téléphone avec votre code (ou composez #150# et confirmez le paiement en attente). Votre formule démarre dès que le paiement passe.';

  @override
  String get subLeave =>
      'Vous pouvez quitter cet écran : la formule démarre quand même, et vous recevrez une notification.';

  @override
  String subDoneTitle(String plan) {
    return '$plan est activé';
  }

  @override
  String subDoneUntil(String date) {
    return 'Valable jusqu’au $date.';
  }

  @override
  String get subInProgress =>
      'Un paiement de formule attend déjà votre validation sur votre téléphone.';

  @override
  String get subUnavailableNow =>
      'Les formules payantes ne sont pas disponibles pour le moment. Réessayez plus tard.';
}
