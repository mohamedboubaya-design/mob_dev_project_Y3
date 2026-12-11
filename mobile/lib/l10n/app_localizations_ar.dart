// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Fixy';

  @override
  String get appTagline => 'حرفيوكم الموثوقون في الجزائر';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navRequests => 'الطلبات';

  @override
  String get navFavorites => 'المفضلة';

  @override
  String get navReviews => 'التقييمات';

  @override
  String get navProfile => 'حسابي';

  @override
  String homeGreeting(String name) {
    return 'مرحباً $name';
  }

  @override
  String get searchPlaceholder => 'سباك، كهربائي، حيدرة…';

  @override
  String get requestsTitle => 'طلباتي';

  @override
  String get favoritesTitle => 'المفضلة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get myProfileTitle => 'ملفي الشخصي';

  @override
  String get languageSectionTitle => 'Langue / Language / اللغة';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logoutConfirmBody =>
      'يمكنك إعادة تسجيل الدخول برقم هاتفك وكلمة المرور.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get save => 'حفظ';

  @override
  String get call => 'اتصال';

  @override
  String get add => 'إضافة';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get options => 'خيارات';

  @override
  String get roleClient => 'زبون';

  @override
  String get roleProvider => 'مقدم خدمة';

  @override
  String get editMyInfo => 'تعديل معلوماتي';

  @override
  String get myInfoTitle => 'معلوماتي';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get emailOptionalLabel => 'البريد الإلكتروني (اختياري)';

  @override
  String get infoSavedToast => 'تم حفظ المعلومات';

  @override
  String get editProProfile => 'تعديل ملفي المهني';

  @override
  String get viewPublicProfile => 'عرض ملفي العام';

  @override
  String get savedAddresses => 'العناوين المحفوظة';

  @override
  String get savedAddressesEmpty => 'أضف عنوان منزلك لإرسال الطلبات بشكل أسرع.';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get fcmNotConfigured => 'لم يتم إعداد Firebase لهذا التطبيق بعد.';

  @override
  String get fcmPermissionDenied => 'لم يتم منح إذن الإشعارات.';

  @override
  String get fcmTokenSaved =>
      'تم حفظ معرّف FCM على هذا الجهاز. انسخه من وحدة التصحيح لإرسال إشعار تجريبي.';

  @override
  String get fcmEnableFailed => 'تعذر تفعيل الإشعارات.';

  @override
  String get notifyNewRequests => 'الطلبات الجديدة';

  @override
  String get notifyRequestUpdates => 'الردود على طلباتي';

  @override
  String get notifyPromos => 'نصائح وجديد Fixy';

  @override
  String get accountSection => 'الحساب';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get privacySubtitle =>
      'رقم هاتفك يظهر فقط للحرفيين الذين تتواصل معهم.';

  @override
  String get aboutTitle => 'حول Fixy';

  @override
  String get aboutSubtitle => 'الإصدار MVP 1.0 · حرفيوكم الموثوقون في الجزائر';

  @override
  String homeGreetingEvening(String name) {
    return 'مساء الخير $name';
  }

  @override
  String get homeQuestion => 'ماذا تحتاج اليوم؟';

  @override
  String get homeCategories => 'الفئات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String seeAllCount(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get homePopular => 'الحرفيون الأكثر طلبًا';

  @override
  String get changeLocation => 'تغيير الموقع';

  @override
  String get chooseAddress => 'اختر عنوانًا';

  @override
  String get searchArtisan => 'ابحث عن حرفي';

  @override
  String get homeSearchHint => 'سبّاك، كهربائي، دهّان…';

  @override
  String get filtersTitle => 'الفلاتر';

  @override
  String get howItWorks => 'كيف يعمل';

  @override
  String get howStep1 => 'اختر حرفيًا حسب التقييمات والأسعار بالدينار.';

  @override
  String get howStep2 => 'اتصل به مباشرة أو أرسل طلبًا.';

  @override
  String get howStep3 => 'بعد انتهاء الخدمة، اترك تقييمك.';

  @override
  String favAddedNamed(String name) {
    return 'تمت إضافة $name إلى المفضلة';
  }

  @override
  String get favAdded => 'تمت الإضافة إلى المفضلة';

  @override
  String get favRemoved => 'تمت الإزالة من المفضلة';

  @override
  String get favAdd => 'أضف إلى المفضلة';

  @override
  String get favRemove => 'أزل من المفضلة';

  @override
  String get viewProfile => 'عرض الملف';

  @override
  String get fromPrice => 'ابتداءً من';

  @override
  String get availableNow => 'متاح';

  @override
  String get busyToday => 'مشغول اليوم';

  @override
  String get verified => 'موثّق';

  @override
  String get reset => 'إعادة الضبط';

  @override
  String get filterTrade => 'المهنة';

  @override
  String get allMasc => 'الكل';

  @override
  String get allFem => 'الكل';

  @override
  String get filterWilaya => 'الولاية';

  @override
  String get filterCommunes => 'البلديات';

  @override
  String get minRating => 'أدنى تقييم';

  @override
  String get maxPrice => 'أقصى سعر تقريبي';

  @override
  String get availability => 'التوفر';

  @override
  String get availableToday => 'متاح اليوم';

  @override
  String get availableWeekend => 'متاح في عطلة نهاية الأسبوع';

  @override
  String get acceptsUrgent => 'يقبل الحالات العاجلة';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String showResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count نتيجة',
      few: 'عرض $count نتائج',
      two: 'عرض نتيجتين',
      one: 'عرض نتيجة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get weekend => 'عطلة نهاية الأسبوع';

  @override
  String get urgent => 'حالات عاجلة';

  @override
  String get search => 'بحث';

  @override
  String get resultsHint => 'الاسم، المهنة، البلدية…';

  @override
  String get clear => 'مسح';

  @override
  String removeFilter(String label) {
    return 'إزالة الفلتر $label';
  }

  @override
  String get noPros => 'لا يوجد حرفيون';

  @override
  String prosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حرفيًا',
      few: '$count حرفيين',
      two: 'حرفيان',
      one: 'حرفي واحد',
    );
    return '$_temp0';
  }

  @override
  String get noMatchTitle => 'لا يوجد حرفي مطابق';

  @override
  String get noMatchText => 'جرّب بلدية أخرى أو أزل بعض الفلاتر.';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get sortRecommended => 'المقترحون';

  @override
  String get sortRating => 'الأعلى تقييمًا';

  @override
  String get sortPriceAsc => 'السعر تصاعديًا';

  @override
  String get sortPriceDesc => 'السعر تنازليًا';

  @override
  String get sortExperience => 'الأكثر خبرة';

  @override
  String get tradePlombier => 'سبّاك';

  @override
  String get tradeElectricien => 'كهربائي';

  @override
  String get tradeMacon => 'بنّاء';

  @override
  String get tradePeintre => 'دهّان';

  @override
  String get tradeNettoyeur => 'عامل تنظيف';

  @override
  String get tradeMenuisier => 'نجّار';

  @override
  String get tradeClimatisation => 'تكييف';

  @override
  String get tradeSerrurier => 'صانع أقفال';

  @override
  String get proNotFound => 'الحرفي غير موجود.';

  @override
  String get myPublicProfile => 'ملفي العام';

  @override
  String yearsExperience(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة خبرة',
      few: '$count سنوات خبرة',
      two: 'سنتان خبرة',
      one: 'سنة خبرة',
    );
    return '$_temp0';
  }

  @override
  String get about => 'نبذة';

  @override
  String get noBio => 'لم يضف هذا الحرفي وصفًا بعد.';

  @override
  String alsoCovers(String places) {
    return 'يعمل أيضًا في: $places';
  }

  @override
  String get indicativePrices => 'أسعار تقريبية';

  @override
  String get noPrices => 'لا توجد أسعار.';

  @override
  String get pricesNote =>
      'الأسعار تقريبية وتُؤكَّد عبر الهاتف. يتم الدفع مباشرة للحرفي.';

  @override
  String get clientReviews => 'آراء العملاء';

  @override
  String get noReviews => 'لا توجد تقييمات بعد.';

  @override
  String get requestService => 'طلب خدمة';

  @override
  String get seeReviews => 'عرض التقييمات';

  @override
  String reviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
      zero: 'لا تقييمات',
    );
    return '$_temp0';
  }

  @override
  String get fromLabel => 'ابتداءً من';

  @override
  String yearsShort(int count) {
    return '$count سنة';
  }

  @override
  String get experienceLabel => 'خبرة';

  @override
  String get directNumber => 'الرقم المباشر';

  @override
  String get copyNumber => 'نسخ الرقم';

  @override
  String get numberCopied => 'تم نسخ الرقم';

  @override
  String get reqOther => 'أخرى (يُرجى التحديد)';

  @override
  String get reqDateHelp => 'تاريخ التدخل';

  @override
  String get reqTimeHelp => 'الوقت المفضل';

  @override
  String get validate => 'تأكيد';

  @override
  String get reqPickDateTime => 'اختر تاريخًا ووقتًا.';

  @override
  String get reqService => 'الخدمة';

  @override
  String get reqDescribe => 'صف المشكلة';

  @override
  String get reqDescribeHint => 'مثال: تسرّب تحت حوض المطبخ منذ هذا الصباح…';

  @override
  String get reqAddress => 'عنوان التدخل';

  @override
  String get reqNewAddress => 'جديد';

  @override
  String get reqAddressHint => 'الشارع، المبنى، البلدية';

  @override
  String get reqDateTime => 'التاريخ والوقت المفضلان';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get reqPhoto => 'صورة المشكلة (اختياري)';

  @override
  String get reqPhotoTitle => 'صورة المشكلة';

  @override
  String get reqConfirm => 'تأكيد الطلب';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get change => 'تغيير';

  @override
  String get reqSent => 'تم إرسال الطلب!';

  @override
  String reqSentBody(String name) {
    return 'سيتلقى $name طلبك. سترى الرد في «الطلبات». للإسراع، اتصل به.';
  }

  @override
  String get addressLabel => 'العنوان';

  @override
  String get callProvider => 'الاتصال بالحرفي';

  @override
  String get seeRequestDetails => 'عرض تفاصيل الطلب';

  @override
  String get backHome => 'العودة إلى الرئيسية';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusAccepted => 'مقبول';

  @override
  String get statusDone => 'منتهٍ';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get allPrices => 'كل الأسعار';

  @override
  String upTo(String amount) {
    return 'حتى $amount';
  }

  @override
  String get noRequestsYet => 'لا توجد طلبات بعد';

  @override
  String get nothingHere => 'لا شيء هنا';

  @override
  String get noRequestsText => 'ابحث عن حرفي وأرسل له طلبًا، وسيظهر هنا.';

  @override
  String get noRequestsStatus => 'لا توجد طلبات بهذه الحالة.';

  @override
  String get findPro => 'ابحث عن حرفي';

  @override
  String get refusedByPro => 'رفضه الحرفي';

  @override
  String get reviewSent => 'تم إرسال التقييم';

  @override
  String get rate => 'قيّم';

  @override
  String get details => 'التفاصيل';

  @override
  String get cancelRequestTitle => 'إلغاء الطلب؟';

  @override
  String get cancelRequestText => 'لن يتمكن الحرفي من قبوله بعد الآن.';

  @override
  String get cancelRequestConfirm => 'إلغاء الطلب';

  @override
  String get requestCancelled => 'تم إلغاء الطلب';

  @override
  String get back => 'رجوع';
}
