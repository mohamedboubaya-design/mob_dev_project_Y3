import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// Nom de l'application
  ///
  /// In fr, this message translates to:
  /// **'Fixy'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In fr, this message translates to:
  /// **'Vos artisans de confiance en Algérie'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get navRequests;

  /// No description provided for @navFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get navFavorites;

  /// No description provided for @navReviews.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get navReviews;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @homeGreeting.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {name}'**
  String homeGreeting(String name);

  /// No description provided for @searchPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Plombier, électricien, Hydra…'**
  String get searchPlaceholder;

  /// No description provided for @requestsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes demandes'**
  String get requestsTitle;

  /// No description provided for @favoritesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get favoritesTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @myProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get myProfileTitle;

  /// No description provided for @languageSectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Langue / Language / اللغة'**
  String get languageSectionTitle;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageArabic.
  ///
  /// In fr, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous pourrez vous reconnecter avec votre numéro et votre mot de passe.'**
  String get logoutConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @call.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get call;

  /// No description provided for @add.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @options.
  ///
  /// In fr, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @roleClient.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get roleClient;

  /// No description provided for @roleProvider.
  ///
  /// In fr, this message translates to:
  /// **'Prestataire'**
  String get roleProvider;

  /// No description provided for @editMyInfo.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mes informations'**
  String get editMyInfo;

  /// No description provided for @myInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes informations'**
  String get myInfoTitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullNameLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phoneLabel;

  /// No description provided for @emailOptionalLabel.
  ///
  /// In fr, this message translates to:
  /// **'E-mail (facultatif)'**
  String get emailOptionalLabel;

  /// No description provided for @infoSavedToast.
  ///
  /// In fr, this message translates to:
  /// **'Informations enregistrées'**
  String get infoSavedToast;

  /// No description provided for @editProProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon profil professionnel'**
  String get editProProfile;

  /// No description provided for @viewPublicProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir mon profil public'**
  String get viewPublicProfile;

  /// No description provided for @savedAddresses.
  ///
  /// In fr, this message translates to:
  /// **'Adresses enregistrées'**
  String get savedAddresses;

  /// No description provided for @savedAddressesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez votre domicile pour remplir vos demandes plus vite.'**
  String get savedAddressesEmpty;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @fcmNotConfigured.
  ///
  /// In fr, this message translates to:
  /// **'Firebase n’est pas encore configuré pour cette application.'**
  String get fcmNotConfigured;

  /// No description provided for @fcmPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'L’autorisation des notifications a été refusée.'**
  String get fcmPermissionDenied;

  /// No description provided for @fcmTokenSaved.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant FCM enregistré sur cet appareil. Copiez-le depuis la console de débogage pour envoyer un test.'**
  String get fcmTokenSaved;

  /// No description provided for @fcmEnableFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’activer les notifications.'**
  String get fcmEnableFailed;

  /// No description provided for @notifyNewRequests.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelles demandes'**
  String get notifyNewRequests;

  /// No description provided for @notifyRequestUpdates.
  ///
  /// In fr, this message translates to:
  /// **'Réponses à mes demandes'**
  String get notifyRequestUpdates;

  /// No description provided for @notifyPromos.
  ///
  /// In fr, this message translates to:
  /// **'Conseils et nouveautés Fixy'**
  String get notifyPromos;

  /// No description provided for @accountSection.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get accountSection;

  /// No description provided for @privacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get privacyTitle;

  /// No description provided for @privacySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre numéro n’est visible que par les artisans à qui vous écrivez.'**
  String get privacySubtitle;

  /// No description provided for @aboutTitle.
  ///
  /// In fr, this message translates to:
  /// **'À propos de Fixy'**
  String get aboutTitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Version MVP 1.0 · Vos artisans de confiance en Algérie'**
  String get aboutSubtitle;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In fr, this message translates to:
  /// **'Bonsoir {name}'**
  String homeGreetingEvening(String name);

  /// No description provided for @homeQuestion.
  ///
  /// In fr, this message translates to:
  /// **'De quoi avez-vous besoin aujourd’hui ?'**
  String get homeQuestion;

  /// No description provided for @homeCategories.
  ///
  /// In fr, this message translates to:
  /// **'Catégories'**
  String get homeCategories;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get seeAll;

  /// No description provided for @seeAllCount.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir ({count})'**
  String seeAllCount(int count);

  /// No description provided for @homePopular.
  ///
  /// In fr, this message translates to:
  /// **'Artisans populaires'**
  String get homePopular;

  /// No description provided for @changeLocation.
  ///
  /// In fr, this message translates to:
  /// **'Changer de localisation'**
  String get changeLocation;

  /// No description provided for @chooseAddress.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une adresse'**
  String get chooseAddress;

  /// No description provided for @searchArtisan.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un artisan'**
  String get searchArtisan;

  /// No description provided for @homeSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Plombier, électricien, peintre…'**
  String get homeSearchHint;

  /// No description provided for @filtersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get filtersTitle;

  /// No description provided for @howItWorks.
  ///
  /// In fr, this message translates to:
  /// **'Comment ça marche'**
  String get howItWorks;

  /// No description provided for @howStep1.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un artisan selon les avis et les prix en DA.'**
  String get howStep1;

  /// No description provided for @howStep2.
  ///
  /// In fr, this message translates to:
  /// **'Appelez-le directement, ou envoyez une demande.'**
  String get howStep2;

  /// No description provided for @howStep3.
  ///
  /// In fr, this message translates to:
  /// **'Une fois le service terminé, laissez votre avis.'**
  String get howStep3;

  /// No description provided for @favAddedNamed.
  ///
  /// In fr, this message translates to:
  /// **'{name} ajouté aux favoris'**
  String favAddedNamed(String name);

  /// No description provided for @favAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté aux favoris'**
  String get favAdded;

  /// No description provided for @favRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Retiré des favoris'**
  String get favRemoved;

  /// No description provided for @favAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter aux favoris'**
  String get favAdd;

  /// No description provided for @favRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des favoris'**
  String get favRemove;

  /// No description provided for @viewProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir le profil'**
  String get viewProfile;

  /// No description provided for @fromPrice.
  ///
  /// In fr, this message translates to:
  /// **'À partir de'**
  String get fromPrice;

  /// No description provided for @availableNow.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get availableNow;

  /// No description provided for @busyToday.
  ///
  /// In fr, this message translates to:
  /// **'Occupé aujourd’hui'**
  String get busyToday;

  /// No description provided for @verified.
  ///
  /// In fr, this message translates to:
  /// **'Vérifié'**
  String get verified;

  /// No description provided for @reset.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get reset;

  /// No description provided for @filterTrade.
  ///
  /// In fr, this message translates to:
  /// **'Métier'**
  String get filterTrade;

  /// No description provided for @allMasc.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get allMasc;

  /// No description provided for @allFem.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get allFem;

  /// No description provided for @filterWilaya.
  ///
  /// In fr, this message translates to:
  /// **'Wilaya'**
  String get filterWilaya;

  /// No description provided for @filterCommunes.
  ///
  /// In fr, this message translates to:
  /// **'Communes'**
  String get filterCommunes;

  /// No description provided for @minRating.
  ///
  /// In fr, this message translates to:
  /// **'Note minimale'**
  String get minRating;

  /// No description provided for @maxPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix indicatif maximum'**
  String get maxPrice;

  /// No description provided for @availability.
  ///
  /// In fr, this message translates to:
  /// **'Disponibilité'**
  String get availability;

  /// No description provided for @availableToday.
  ///
  /// In fr, this message translates to:
  /// **'Disponible aujourd’hui'**
  String get availableToday;

  /// No description provided for @availableWeekend.
  ///
  /// In fr, this message translates to:
  /// **'Disponible le week-end'**
  String get availableWeekend;

  /// No description provided for @acceptsUrgent.
  ///
  /// In fr, this message translates to:
  /// **'Accepte les urgences'**
  String get acceptsUrgent;

  /// No description provided for @sortBy.
  ///
  /// In fr, this message translates to:
  /// **'Trier par'**
  String get sortBy;

  /// No description provided for @noResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @showResults.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Afficher 1 résultat} other{Afficher {count} résultats}}'**
  String showResults(int count);

  /// No description provided for @weekend.
  ///
  /// In fr, this message translates to:
  /// **'Week-end'**
  String get weekend;

  /// No description provided for @urgent.
  ///
  /// In fr, this message translates to:
  /// **'Urgences'**
  String get urgent;

  /// No description provided for @search.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get search;

  /// No description provided for @resultsHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom, métier, commune…'**
  String get resultsHint;

  /// No description provided for @clear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get clear;

  /// No description provided for @removeFilter.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le filtre {label}'**
  String removeFilter(String label);

  /// No description provided for @noPros.
  ///
  /// In fr, this message translates to:
  /// **'Aucun artisan'**
  String get noPros;

  /// No description provided for @prosCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 artisan} other{{count} artisans}}'**
  String prosCount(int count);

  /// No description provided for @noMatchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun artisan ne correspond'**
  String get noMatchTitle;

  /// No description provided for @noMatchText.
  ///
  /// In fr, this message translates to:
  /// **'Essayez une autre commune, ou retirez quelques filtres.'**
  String get noMatchText;

  /// No description provided for @clearFilters.
  ///
  /// In fr, this message translates to:
  /// **'Effacer les filtres'**
  String get clearFilters;

  /// No description provided for @sortRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Recommandés'**
  String get sortRecommended;

  /// No description provided for @sortRating.
  ///
  /// In fr, this message translates to:
  /// **'Mieux notés'**
  String get sortRating;

  /// No description provided for @sortPriceAsc.
  ///
  /// In fr, this message translates to:
  /// **'Prix croissant'**
  String get sortPriceAsc;

  /// No description provided for @sortPriceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Prix décroissant'**
  String get sortPriceDesc;

  /// No description provided for @sortExperience.
  ///
  /// In fr, this message translates to:
  /// **'Plus expérimentés'**
  String get sortExperience;

  /// No description provided for @tradePlombier.
  ///
  /// In fr, this message translates to:
  /// **'Plombier'**
  String get tradePlombier;

  /// No description provided for @tradeElectricien.
  ///
  /// In fr, this message translates to:
  /// **'Électricien'**
  String get tradeElectricien;

  /// No description provided for @tradeMacon.
  ///
  /// In fr, this message translates to:
  /// **'Maçon'**
  String get tradeMacon;

  /// No description provided for @tradePeintre.
  ///
  /// In fr, this message translates to:
  /// **'Peintre'**
  String get tradePeintre;

  /// No description provided for @tradeNettoyeur.
  ///
  /// In fr, this message translates to:
  /// **'Nettoyeur'**
  String get tradeNettoyeur;

  /// No description provided for @tradeMenuisier.
  ///
  /// In fr, this message translates to:
  /// **'Menuisier'**
  String get tradeMenuisier;

  /// No description provided for @tradeClimatisation.
  ///
  /// In fr, this message translates to:
  /// **'Climatisation'**
  String get tradeClimatisation;

  /// No description provided for @tradeSerrurier.
  ///
  /// In fr, this message translates to:
  /// **'Serrurier'**
  String get tradeSerrurier;

  /// No description provided for @proNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Artisan introuvable.'**
  String get proNotFound;

  /// No description provided for @myPublicProfile.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil public'**
  String get myPublicProfile;

  /// No description provided for @yearsExperience.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 an d’expérience} other{{count} ans d’expérience}}'**
  String yearsExperience(int count);

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @noBio.
  ///
  /// In fr, this message translates to:
  /// **'Cet artisan n’a pas encore ajouté de description.'**
  String get noBio;

  /// No description provided for @alsoCovers.
  ///
  /// In fr, this message translates to:
  /// **'Intervient aussi à : {places}'**
  String alsoCovers(String places);

  /// No description provided for @indicativePrices.
  ///
  /// In fr, this message translates to:
  /// **'Tarifs indicatifs'**
  String get indicativePrices;

  /// No description provided for @noPrices.
  ///
  /// In fr, this message translates to:
  /// **'Aucun tarif renseigné.'**
  String get noPrices;

  /// No description provided for @pricesNote.
  ///
  /// In fr, this message translates to:
  /// **'Prix indicatifs, à confirmer par téléphone. Le paiement se fait directement avec l’artisan.'**
  String get pricesNote;

  /// No description provided for @clientReviews.
  ///
  /// In fr, this message translates to:
  /// **'Avis clients'**
  String get clientReviews;

  /// No description provided for @noReviews.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d’avis.'**
  String get noReviews;

  /// No description provided for @requestService.
  ///
  /// In fr, this message translates to:
  /// **'Demander un service'**
  String get requestService;

  /// No description provided for @seeReviews.
  ///
  /// In fr, this message translates to:
  /// **'Voir les avis'**
  String get seeReviews;

  /// No description provided for @reviewsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 avis} other{{count} avis}}'**
  String reviewsCount(int count);

  /// No description provided for @fromLabel.
  ///
  /// In fr, this message translates to:
  /// **'à partir de'**
  String get fromLabel;

  /// No description provided for @yearsShort.
  ///
  /// In fr, this message translates to:
  /// **'{count} ans'**
  String yearsShort(int count);

  /// No description provided for @experienceLabel.
  ///
  /// In fr, this message translates to:
  /// **'d’expérience'**
  String get experienceLabel;

  /// No description provided for @directNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro direct'**
  String get directNumber;

  /// No description provided for @copyNumber.
  ///
  /// In fr, this message translates to:
  /// **'Copier le numéro'**
  String get copyNumber;

  /// No description provided for @numberCopied.
  ///
  /// In fr, this message translates to:
  /// **'Numéro copié'**
  String get numberCopied;

  /// No description provided for @reqOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre (à préciser)'**
  String get reqOther;

  /// No description provided for @reqDateHelp.
  ///
  /// In fr, this message translates to:
  /// **'Date d’intervention'**
  String get reqDateHelp;

  /// No description provided for @reqTimeHelp.
  ///
  /// In fr, this message translates to:
  /// **'Heure souhaitée'**
  String get reqTimeHelp;

  /// No description provided for @validate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validate;

  /// No description provided for @reqPickDateTime.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une date et une heure.'**
  String get reqPickDateTime;

  /// No description provided for @reqService.
  ///
  /// In fr, this message translates to:
  /// **'Service'**
  String get reqService;

  /// No description provided for @reqDescribe.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez le problème'**
  String get reqDescribe;

  /// No description provided for @reqDescribeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : fuite sous l’évier de la cuisine depuis ce matin…'**
  String get reqDescribeHint;

  /// No description provided for @reqAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse d’intervention'**
  String get reqAddress;

  /// No description provided for @reqNewAddress.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle'**
  String get reqNewAddress;

  /// No description provided for @reqAddressHint.
  ///
  /// In fr, this message translates to:
  /// **'Rue, bâtiment, commune'**
  String get reqAddressHint;

  /// No description provided for @reqDateTime.
  ///
  /// In fr, this message translates to:
  /// **'Date et heure souhaitées'**
  String get reqDateTime;

  /// No description provided for @dateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Heure'**
  String get timeLabel;

  /// No description provided for @reqPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo du problème (facultatif)'**
  String get reqPhoto;

  /// No description provided for @reqPhotoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Photo du problème'**
  String get reqPhotoTitle;

  /// No description provided for @reqConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la demande'**
  String get reqConfirm;

  /// No description provided for @addPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get addPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get changePhoto;

  /// No description provided for @change.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get change;

  /// No description provided for @reqSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée !'**
  String get reqSent;

  /// No description provided for @reqSentBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} va recevoir votre demande. Vous verrez sa réponse dans « Demandes ». Pour aller plus vite, appelez-le.'**
  String reqSentBody(String name);

  /// No description provided for @addressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get addressLabel;

  /// No description provided for @callProvider.
  ///
  /// In fr, this message translates to:
  /// **'Appeler le prestataire'**
  String get callProvider;

  /// No description provided for @seeRequestDetails.
  ///
  /// In fr, this message translates to:
  /// **'Voir les détails de la demande'**
  String get seeRequestDetails;

  /// No description provided for @backHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l’accueil'**
  String get backHome;

  /// No description provided for @statusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get statusPending;

  /// No description provided for @statusAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Acceptée'**
  String get statusAccepted;

  /// No description provided for @statusDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminée'**
  String get statusDone;

  /// No description provided for @statusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get statusCancelled;

  /// No description provided for @allPrices.
  ///
  /// In fr, this message translates to:
  /// **'Tous les prix'**
  String get allPrices;

  /// No description provided for @upTo.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu’à {amount}'**
  String upTo(String amount);

  /// No description provided for @noRequestsYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande pour l’instant'**
  String get noRequestsYet;

  /// No description provided for @nothingHere.
  ///
  /// In fr, this message translates to:
  /// **'Rien ici'**
  String get nothingHere;

  /// No description provided for @noRequestsText.
  ///
  /// In fr, this message translates to:
  /// **'Trouvez un artisan et envoyez-lui une demande : elle apparaîtra ici.'**
  String get noRequestsText;

  /// No description provided for @noRequestsStatus.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande avec ce statut.'**
  String get noRequestsStatus;

  /// No description provided for @findPro.
  ///
  /// In fr, this message translates to:
  /// **'Trouver un artisan'**
  String get findPro;

  /// No description provided for @refusedByPro.
  ///
  /// In fr, this message translates to:
  /// **'Refusée par l’artisan'**
  String get refusedByPro;

  /// No description provided for @reviewSent.
  ///
  /// In fr, this message translates to:
  /// **'Avis envoyé'**
  String get reviewSent;

  /// No description provided for @rate.
  ///
  /// In fr, this message translates to:
  /// **'Évaluer'**
  String get rate;

  /// No description provided for @details.
  ///
  /// In fr, this message translates to:
  /// **'Détails'**
  String get details;

  /// No description provided for @cancelRequestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande ?'**
  String get cancelRequestTitle;

  /// No description provided for @cancelRequestText.
  ///
  /// In fr, this message translates to:
  /// **'Le prestataire ne pourra plus l’accepter.'**
  String get cancelRequestText;

  /// No description provided for @cancelRequestConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get cancelRequestConfirm;

  /// No description provided for @requestCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Demande annulée'**
  String get requestCancelled;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
