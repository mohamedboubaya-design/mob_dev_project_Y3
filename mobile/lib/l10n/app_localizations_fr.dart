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
}
