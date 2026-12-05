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
}
