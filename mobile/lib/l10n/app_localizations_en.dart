// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Fixy';

  @override
  String get appTagline => 'Your trusted tradespeople in Algeria';

  @override
  String get navHome => 'Home';

  @override
  String get navRequests => 'Requests';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navReviews => 'Reviews';

  @override
  String get navProfile => 'Profile';

  @override
  String homeGreeting(String name) {
    return 'Hello $name';
  }

  @override
  String get searchPlaceholder => 'Plumber, electrician, Hydra…';

  @override
  String get requestsTitle => 'My requests';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get myProfileTitle => 'My profile';

  @override
  String get languageSectionTitle => 'Langue / Language / اللغة';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmBody =>
      'You can sign back in anytime with your phone number and password.';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get call => 'Call';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get options => 'Options';

  @override
  String get roleClient => 'Client';

  @override
  String get roleProvider => 'Provider';

  @override
  String get editMyInfo => 'Edit my information';

  @override
  String get myInfoTitle => 'My information';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get emailOptionalLabel => 'Email (optional)';

  @override
  String get infoSavedToast => 'Information saved';

  @override
  String get editProProfile => 'Edit professional profile';

  @override
  String get viewPublicProfile => 'View public profile';

  @override
  String get savedAddresses => 'Saved addresses';

  @override
  String get savedAddressesEmpty =>
      'Add your home address to fill in requests faster.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifyNewRequests => 'New requests';

  @override
  String get notifyRequestUpdates => 'Updates to my requests';

  @override
  String get notifyPromos => 'Fixy tips and news';

  @override
  String get accountSection => 'Account';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacySubtitle =>
      'Your phone number is only visible to providers you contact.';

  @override
  String get aboutTitle => 'About Fixy';

  @override
  String get aboutSubtitle =>
      'Version MVP 1.0 · Your trusted tradespeople in Algeria';
}
