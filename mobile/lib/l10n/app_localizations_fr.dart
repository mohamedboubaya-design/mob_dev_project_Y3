// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Fixy';

  @override
  String get appTagline => 'Vos artisans de confiance en Algérie';

  @override
  String get navHome => 'Accueil';

  @override
  String get navRequests => 'Demandes';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navReviews => 'Avis';

  @override
  String get navProfile => 'Profil';

  @override
  String homeGreeting(String name) {
    return 'Bonjour $name';
  }

  @override
  String get searchPlaceholder => 'Plombier, électricien, Hydra…';

  @override
  String get requestsTitle => 'Mes demandes';

  @override
  String get favoritesTitle => 'Favoris';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get myProfileTitle => 'Mon profil';

  @override
  String get languageSectionTitle => 'Langue / Language / اللغة';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get logoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get logoutConfirmBody =>
      'Vous pourrez vous reconnecter avec votre numéro et votre mot de passe.';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get save => 'Enregistrer';

  @override
  String get call => 'Appeler';

  @override
  String get add => 'Ajouter';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get options => 'Options';

  @override
  String get roleClient => 'Client';

  @override
  String get roleProvider => 'Prestataire';

  @override
  String get editMyInfo => 'Modifier mes informations';

  @override
  String get myInfoTitle => 'Mes informations';

  @override
  String get fullNameLabel => 'Nom complet';

  @override
  String get phoneLabel => 'Téléphone';

  @override
  String get emailOptionalLabel => 'E-mail (facultatif)';

  @override
  String get infoSavedToast => 'Informations enregistrées';

  @override
  String get editProProfile => 'Modifier mon profil professionnel';

  @override
  String get viewPublicProfile => 'Voir mon profil public';

  @override
  String get savedAddresses => 'Adresses enregistrées';

  @override
  String get savedAddressesEmpty =>
      'Ajoutez votre domicile pour remplir vos demandes plus vite.';

  @override
  String get notifications => 'Notifications';

  @override
  String get fcmNotConfigured =>
      'Firebase n’est pas encore configuré pour cette application.';

  @override
  String get fcmPermissionDenied =>
      'L’autorisation des notifications a été refusée.';

  @override
  String get fcmTokenSaved =>
      'Identifiant FCM enregistré sur cet appareil. Copiez-le depuis la console de débogage pour envoyer un test.';

  @override
  String get fcmEnableFailed => 'Impossible d’activer les notifications.';

  @override
  String get notifyNewRequests => 'Nouvelles demandes';

  @override
  String get notifyRequestUpdates => 'Réponses à mes demandes';

  @override
  String get notifyPromos => 'Conseils et nouveautés Fixy';

  @override
  String get accountSection => 'Compte';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacySubtitle =>
      'Votre numéro n’est visible que par les artisans à qui vous écrivez.';

  @override
  String get aboutTitle => 'À propos de Fixy';

  @override
  String get aboutSubtitle =>
      'Version MVP 1.0 · Vos artisans de confiance en Algérie';

  @override
  String homeGreetingEvening(String name) {
    return 'Bonsoir $name';
  }

  @override
  String get homeQuestion => 'De quoi avez-vous besoin aujourd’hui ?';

  @override
  String get homeCategories => 'Catégories';

  @override
  String get seeAll => 'Tout voir';

  @override
  String seeAllCount(int count) {
    return 'Tout voir ($count)';
  }

  @override
  String get homePopular => 'Artisans populaires';

  @override
  String get changeLocation => 'Changer de localisation';

  @override
  String get chooseAddress => 'Choisir une adresse';

  @override
  String get searchArtisan => 'Rechercher un artisan';

  @override
  String get homeSearchHint => 'Plombier, électricien, peintre…';

  @override
  String get filtersTitle => 'Filtres';

  @override
  String get howItWorks => 'Comment ça marche';

  @override
  String get howStep1 =>
      'Choisissez un artisan selon les avis et les prix en DA.';

  @override
  String get howStep2 => 'Appelez-le directement, ou envoyez une demande.';

  @override
  String get howStep3 => 'Une fois le service terminé, laissez votre avis.';

  @override
  String favAddedNamed(String name) {
    return '$name ajouté aux favoris';
  }

  @override
  String get favAdded => 'Ajouté aux favoris';

  @override
  String get favRemoved => 'Retiré des favoris';

  @override
  String get favAdd => 'Ajouter aux favoris';

  @override
  String get favRemove => 'Retirer des favoris';

  @override
  String get viewProfile => 'Voir le profil';

  @override
  String get fromPrice => 'À partir de';

  @override
  String get availableNow => 'Disponible';

  @override
  String get busyToday => 'Occupé aujourd’hui';

  @override
  String get verified => 'Vérifié';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get filterTrade => 'Métier';

  @override
  String get allMasc => 'Tous';

  @override
  String get allFem => 'Toutes';

  @override
  String get filterWilaya => 'Wilaya';

  @override
  String get filterCommunes => 'Communes';

  @override
  String get minRating => 'Note minimale';

  @override
  String get maxPrice => 'Prix indicatif maximum';

  @override
  String get availability => 'Disponibilité';

  @override
  String get availableToday => 'Disponible aujourd’hui';

  @override
  String get availableWeekend => 'Disponible le week-end';

  @override
  String get acceptsUrgent => 'Accepte les urgences';

  @override
  String get sortBy => 'Trier par';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String showResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count résultats',
      one: 'Afficher 1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get weekend => 'Week-end';

  @override
  String get urgent => 'Urgences';

  @override
  String get search => 'Rechercher';

  @override
  String get resultsHint => 'Nom, métier, commune…';

  @override
  String get clear => 'Effacer';

  @override
  String removeFilter(String label) {
    return 'Retirer le filtre $label';
  }

  @override
  String get noPros => 'Aucun artisan';

  @override
  String prosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artisans',
      one: '1 artisan',
    );
    return '$_temp0';
  }

  @override
  String get noMatchTitle => 'Aucun artisan ne correspond';

  @override
  String get noMatchText =>
      'Essayez une autre commune, ou retirez quelques filtres.';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get sortRecommended => 'Recommandés';

  @override
  String get sortRating => 'Mieux notés';

  @override
  String get sortPriceAsc => 'Prix croissant';

  @override
  String get sortPriceDesc => 'Prix décroissant';

  @override
  String get sortExperience => 'Plus expérimentés';

  @override
  String get tradePlombier => 'Plombier';

  @override
  String get tradeElectricien => 'Électricien';

  @override
  String get tradeMacon => 'Maçon';

  @override
  String get tradePeintre => 'Peintre';

  @override
  String get tradeNettoyeur => 'Nettoyeur';

  @override
  String get tradeMenuisier => 'Menuisier';

  @override
  String get tradeClimatisation => 'Climatisation';

  @override
  String get tradeSerrurier => 'Serrurier';

  @override
  String get proNotFound => 'Artisan introuvable.';

  @override
  String get myPublicProfile => 'Mon profil public';

  @override
  String yearsExperience(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans d’expérience',
      one: '1 an d’expérience',
    );
    return '$_temp0';
  }

  @override
  String get about => 'À propos';

  @override
  String get noBio => 'Cet artisan n’a pas encore ajouté de description.';

  @override
  String alsoCovers(String places) {
    return 'Intervient aussi à : $places';
  }

  @override
  String get indicativePrices => 'Tarifs indicatifs';

  @override
  String get noPrices => 'Aucun tarif renseigné.';

  @override
  String get pricesNote =>
      'Prix indicatifs, à confirmer par téléphone. Le paiement se fait directement avec l’artisan.';

  @override
  String get clientReviews => 'Avis clients';

  @override
  String get noReviews => 'Pas encore d’avis.';

  @override
  String get requestService => 'Demander un service';

  @override
  String get seeReviews => 'Voir les avis';

  @override
  String reviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String get fromLabel => 'à partir de';

  @override
  String yearsShort(int count) {
    return '$count ans';
  }

  @override
  String get experienceLabel => 'd’expérience';

  @override
  String get directNumber => 'Numéro direct';

  @override
  String get copyNumber => 'Copier le numéro';

  @override
  String get numberCopied => 'Numéro copié';

  @override
  String get reqOther => 'Autre (à préciser)';

  @override
  String get reqDateHelp => 'Date d’intervention';

  @override
  String get reqTimeHelp => 'Heure souhaitée';

  @override
  String get validate => 'Valider';

  @override
  String get reqPickDateTime => 'Choisissez une date et une heure.';

  @override
  String get reqService => 'Service';

  @override
  String get reqDescribe => 'Décrivez le problème';

  @override
  String get reqDescribeHint =>
      'Ex. : fuite sous l’évier de la cuisine depuis ce matin…';

  @override
  String get reqAddress => 'Adresse d’intervention';

  @override
  String get reqNewAddress => 'Nouvelle';

  @override
  String get reqAddressHint => 'Rue, bâtiment, commune';

  @override
  String get reqDateTime => 'Date et heure souhaitées';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Heure';

  @override
  String get reqPhoto => 'Photo du problème (facultatif)';

  @override
  String get reqPhotoTitle => 'Photo du problème';

  @override
  String get reqConfirm => 'Confirmer la demande';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get change => 'Changer';

  @override
  String get reqSent => 'Demande envoyée !';

  @override
  String reqSentBody(String name) {
    return '$name va recevoir votre demande. Vous verrez sa réponse dans « Demandes ». Pour aller plus vite, appelez-le.';
  }

  @override
  String get addressLabel => 'Adresse';

  @override
  String get callProvider => 'Appeler le prestataire';

  @override
  String get seeRequestDetails => 'Voir les détails de la demande';

  @override
  String get backHome => 'Retour à l’accueil';

  @override
  String get statusPending => 'En attente';

  @override
  String get statusAccepted => 'Acceptée';

  @override
  String get statusDone => 'Terminée';

  @override
  String get statusCancelled => 'Annulée';

  @override
  String get allPrices => 'Tous les prix';

  @override
  String upTo(String amount) {
    return 'Jusqu’à $amount';
  }

  @override
  String get noRequestsYet => 'Aucune demande pour l’instant';

  @override
  String get nothingHere => 'Rien ici';

  @override
  String get noRequestsText =>
      'Trouvez un artisan et envoyez-lui une demande : elle apparaîtra ici.';

  @override
  String get noRequestsStatus => 'Aucune demande avec ce statut.';

  @override
  String get findPro => 'Trouver un artisan';

  @override
  String get refusedByPro => 'Refusée par l’artisan';

  @override
  String get reviewSent => 'Avis envoyé';

  @override
  String get rate => 'Évaluer';

  @override
  String get details => 'Détails';

  @override
  String get cancelRequestTitle => 'Annuler la demande ?';

  @override
  String get cancelRequestText => 'Le prestataire ne pourra plus l’accepter.';

  @override
  String get cancelRequestConfirm => 'Annuler la demande';

  @override
  String get requestCancelled => 'Demande annulée';

  @override
  String get back => 'Retour';
}
