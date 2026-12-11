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
  String get fcmNotConfigured => 'Firebase is not configured for this app yet.';

  @override
  String get fcmPermissionDenied => 'Notification permission was not granted.';

  @override
  String get fcmTokenSaved =>
      'FCM installation ID saved on this device. Copy it from the debug console to send a test push.';

  @override
  String get fcmEnableFailed => 'Could not enable notifications.';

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

  @override
  String homeGreetingEvening(String name) {
    return 'Good evening $name';
  }

  @override
  String get homeQuestion => 'What do you need today?';

  @override
  String get homeCategories => 'Categories';

  @override
  String get seeAll => 'See all';

  @override
  String seeAllCount(int count) {
    return 'See all ($count)';
  }

  @override
  String get homePopular => 'Popular pros';

  @override
  String get changeLocation => 'Change location';

  @override
  String get chooseAddress => 'Choose an address';

  @override
  String get searchArtisan => 'Search for a pro';

  @override
  String get homeSearchHint => 'Plumber, electrician, painter…';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get howItWorks => 'How it works';

  @override
  String get howStep1 => 'Pick a pro by reviews and prices in DA.';

  @override
  String get howStep2 => 'Call them directly, or send a request.';

  @override
  String get howStep3 => 'Once the job is done, leave a review.';

  @override
  String favAddedNamed(String name) {
    return '$name added to favorites';
  }

  @override
  String get favAdded => 'Added to favorites';

  @override
  String get favRemoved => 'Removed from favorites';

  @override
  String get favAdd => 'Add to favorites';

  @override
  String get favRemove => 'Remove from favorites';

  @override
  String get viewProfile => 'View profile';

  @override
  String get fromPrice => 'From';

  @override
  String get availableNow => 'Available';

  @override
  String get busyToday => 'Busy today';

  @override
  String get verified => 'Verified';

  @override
  String get reset => 'Reset';

  @override
  String get filterTrade => 'Trade';

  @override
  String get allMasc => 'All';

  @override
  String get allFem => 'All';

  @override
  String get filterWilaya => 'Wilaya';

  @override
  String get filterCommunes => 'Communes';

  @override
  String get minRating => 'Minimum rating';

  @override
  String get maxPrice => 'Maximum price';

  @override
  String get availability => 'Availability';

  @override
  String get availableToday => 'Available today';

  @override
  String get availableWeekend => 'Available on weekends';

  @override
  String get acceptsUrgent => 'Takes emergencies';

  @override
  String get sortBy => 'Sort by';

  @override
  String get noResults => 'No results';

  @override
  String showResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count results',
      one: 'Show 1 result',
    );
    return '$_temp0';
  }

  @override
  String get weekend => 'Weekend';

  @override
  String get urgent => 'Emergencies';

  @override
  String get search => 'Search';

  @override
  String get resultsHint => 'Name, trade, commune…';

  @override
  String get clear => 'Clear';

  @override
  String removeFilter(String label) {
    return 'Remove filter $label';
  }

  @override
  String get noPros => 'No pros';

  @override
  String prosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pros',
      one: '1 pro',
    );
    return '$_temp0';
  }

  @override
  String get noMatchTitle => 'No pro matches';

  @override
  String get noMatchText => 'Try another commune, or remove some filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get sortRecommended => 'Recommended';

  @override
  String get sortRating => 'Top rated';

  @override
  String get sortPriceAsc => 'Price: low to high';

  @override
  String get sortPriceDesc => 'Price: high to low';

  @override
  String get sortExperience => 'Most experienced';

  @override
  String get tradePlombier => 'Plumber';

  @override
  String get tradeElectricien => 'Electrician';

  @override
  String get tradeMacon => 'Mason';

  @override
  String get tradePeintre => 'Painter';

  @override
  String get tradeNettoyeur => 'Cleaner';

  @override
  String get tradeMenuisier => 'Carpenter';

  @override
  String get tradeClimatisation => 'Air conditioning';

  @override
  String get tradeSerrurier => 'Locksmith';

  @override
  String get proNotFound => 'Pro not found.';

  @override
  String get myPublicProfile => 'My public profile';

  @override
  String yearsExperience(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years of experience',
      one: '1 year of experience',
    );
    return '$_temp0';
  }

  @override
  String get about => 'About';

  @override
  String get noBio => 'This pro hasn\'t added a description yet.';

  @override
  String alsoCovers(String places) {
    return 'Also works in: $places';
  }

  @override
  String get indicativePrices => 'Indicative prices';

  @override
  String get noPrices => 'No prices listed.';

  @override
  String get pricesNote =>
      'Prices are indicative, confirm them by phone. You pay the pro directly.';

  @override
  String get clientReviews => 'Client reviews';

  @override
  String get noReviews => 'No reviews yet.';

  @override
  String get requestService => 'Request a service';

  @override
  String get seeReviews => 'See reviews';

  @override
  String reviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get fromLabel => 'from';

  @override
  String yearsShort(int count) {
    return '$count yrs';
  }

  @override
  String get experienceLabel => 'experience';

  @override
  String get directNumber => 'Direct number';

  @override
  String get copyNumber => 'Copy number';

  @override
  String get numberCopied => 'Number copied';

  @override
  String get reqOther => 'Other (please specify)';

  @override
  String get reqDateHelp => 'Job date';

  @override
  String get reqTimeHelp => 'Preferred time';

  @override
  String get validate => 'OK';

  @override
  String get reqPickDateTime => 'Choose a date and a time.';

  @override
  String get reqService => 'Service';

  @override
  String get reqDescribe => 'Describe the problem';

  @override
  String get reqDescribeHint =>
      'E.g. a leak under the kitchen sink since this morning…';

  @override
  String get reqAddress => 'Job address';

  @override
  String get reqNewAddress => 'New';

  @override
  String get reqAddressHint => 'Street, building, commune';

  @override
  String get reqDateTime => 'Preferred date and time';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get reqPhoto => 'Photo of the problem (optional)';

  @override
  String get reqPhotoTitle => 'Photo of the problem';

  @override
  String get reqConfirm => 'Confirm request';

  @override
  String get addPhoto => 'Add a photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get change => 'Change';

  @override
  String get reqSent => 'Request sent!';

  @override
  String reqSentBody(String name) {
    return '$name will get your request. You will see the answer in “Requests”. To go faster, call them.';
  }

  @override
  String get addressLabel => 'Address';

  @override
  String get callProvider => 'Call the provider';

  @override
  String get seeRequestDetails => 'See request details';

  @override
  String get backHome => 'Back to home';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusDone => 'Done';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get allPrices => 'All prices';

  @override
  String upTo(String amount) {
    return 'Up to $amount';
  }

  @override
  String get noRequestsYet => 'No requests yet';

  @override
  String get nothingHere => 'Nothing here';

  @override
  String get noRequestsText =>
      'Find a pro and send them a request: it will show up here.';

  @override
  String get noRequestsStatus => 'No requests with this status.';

  @override
  String get findPro => 'Find a pro';

  @override
  String get refusedByPro => 'Declined by the pro';

  @override
  String get reviewSent => 'Review sent';

  @override
  String get rate => 'Rate';

  @override
  String get details => 'Details';

  @override
  String get cancelRequestTitle => 'Cancel the request?';

  @override
  String get cancelRequestText =>
      'The provider will no longer be able to accept it.';

  @override
  String get cancelRequestConfirm => 'Cancel request';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get back => 'Back';
}
