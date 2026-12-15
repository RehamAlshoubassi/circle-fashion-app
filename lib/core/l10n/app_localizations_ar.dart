// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Circle Fashion';

  @override
  String get splashTagline => 'البسها، أحبّها، ثم امنحها حياة جديدة';

  @override
  String get shopTagline => 'تسوّق بوعي، وتبرّع بما لم تعد ترتديه.';

  @override
  String get navShop => 'المتجر';

  @override
  String get navCart => 'السلة';

  @override
  String get navDonate => 'تبرّع';

  @override
  String get navActivity => 'نشاطي';

  @override
  String get categoryAll => 'الكل';

  @override
  String get categoryCoats => 'معاطف وجاكيتات';

  @override
  String get categoryDresses => 'فساتين وجمبسوت';

  @override
  String get categoryTops => 'قمصان وبلوزات';

  @override
  String get categoryBottoms => 'بناطيل وتنانير';

  @override
  String get categorySuits => 'بليزرات وبدلات';

  @override
  String get sizeLabel => 'المقاس';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get productDetails => 'تفاصيل المنتج';

  @override
  String get chooseSizeFirst => 'اختر المقاس أولًا';

  @override
  String addedToCart(String name, String size) {
    return 'تمت إضافة $name ($size) إلى السلة';
  }

  @override
  String get decrease => 'إنقاص';

  @override
  String get increase => 'زيادة';

  @override
  String get remove => 'حذف';

  @override
  String get cartTitle => 'سلتي';

  @override
  String get cartEmptyTitle => 'سلتك فارغة';

  @override
  String get cartEmptyMessage => 'القطع التي تضيفها من المتجر ستظهر هنا.';

  @override
  String get startShopping => 'ابدأ التسوق';

  @override
  String get couponHint => 'رمز الخصم';

  @override
  String get apply => 'تطبيق';

  @override
  String get couponApplied => 'تم تطبيق الخصم: 10%';

  @override
  String get couponInvalid => 'رمز الخصم غير صحيح';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String discountWithCode(String code) {
    return 'الخصم ($code)';
  }

  @override
  String get shipping => 'الشحن';

  @override
  String get free => 'مجاني';

  @override
  String get total => 'الإجمالي';

  @override
  String get placeOrder => 'تأكيد الطلب';

  @override
  String get placeOrderTitle => 'تأكيد الطلب؟';

  @override
  String placeOrderMessage(String total) {
    return 'الإجمالي $total. الدفع عند الاستلام.';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get orderPlaced => 'شكرًا لك! تم تأكيد طلبك';

  @override
  String sizeAndPrice(String size, String price) {
    return 'المقاس $size  •  $price';
  }

  @override
  String get donateTitle => 'تبرّع بالملابس';

  @override
  String get donateIntro =>
      'امنح ملابسك حياة ثانية. املأ النموذج وسيتواصل فريقنا لاستلامها.';

  @override
  String get donorName => 'اسم المتبرع';

  @override
  String get donorNameError => 'أدخل اسمك';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get phoneError => 'أدخل رقم هاتف صحيح';

  @override
  String get clothingType => 'نوع الملابس';

  @override
  String get clothingTypeError => 'اختر نوع الملابس';

  @override
  String get condition => 'الحالة';

  @override
  String get conditionError => 'اختر الحالة';

  @override
  String get piecesCount => 'عدد القطع';

  @override
  String get piecesError => 'أدخل رقمًا من 1 إلى 100';

  @override
  String get notesOptional => 'ملاحظات (اختياري)';

  @override
  String get submitDonation => 'إرسال التبرع';

  @override
  String get donationThanks => 'شكرًا لك! سنتواصل معك لاستلام الملابس';

  @override
  String get typeShirts => 'قمصان';

  @override
  String get typePants => 'بناطيل';

  @override
  String get typeJackets => 'جاكيتات';

  @override
  String get typeDresses => 'فساتين';

  @override
  String get typeCoats => 'معاطف';

  @override
  String get typeBlazers => 'بليزرات';

  @override
  String get typeSkirts => 'تنانير';

  @override
  String get typeJumpsuits => 'جمبسوت';

  @override
  String get conditionNew => 'جديدة';

  @override
  String get conditionGentlyUsed => 'مستعملة بحالة ممتازة';

  @override
  String get conditionUsed => 'مستعملة';

  @override
  String get activityTitle => 'نشاطي';

  @override
  String get ordersTab => 'الطلبات';

  @override
  String get donationsTab => 'التبرعات';

  @override
  String get ordersPlaced => 'طلبات';

  @override
  String get piecesDonated => 'قطع متبرَّع بها';

  @override
  String get noOrdersTitle => 'لا توجد طلبات بعد';

  @override
  String get noOrdersMessage => 'ستظهر طلباتك هنا.';

  @override
  String get noDonationsTitle => 'لا توجد تبرعات بعد';

  @override
  String get noDonationsMessage => 'ستظهر الملابس التي تتبرع بها هنا.';

  @override
  String get impactTitle => 'أثرك';

  @override
  String get impactEmpty => 'تبرّع بملابسك لترى كم توفّر من النفايات';

  @override
  String impactKg(String kg) {
    return '$kg كغ';
  }

  @override
  String get impactMessage => 'من الملابس أُنقذت من المكبّات';

  @override
  String orderNumber(String number) {
    return 'طلب رقم $number';
  }

  @override
  String get pendingPickup => 'بانتظار الاستلام';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageSystem => 'لغة الجهاز';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعة',
      many: '$count قطعة',
      few: '$count قطع',
      two: 'قطعتان',
      one: 'قطعة واحدة',
      zero: 'لا قطع',
    );
    return '$_temp0';
  }

  @override
  String get donateBannerTitle => 'عندك ملابس لم تعد ترتديها؟';

  @override
  String get donateBannerBody => 'امنحها حياة ثانية، ونحن نستلمها منك.';

  @override
  String get donateBannerButton => 'تبرّع الآن';

  @override
  String get categoryFavorites => 'المفضلة';

  @override
  String get addFavorite => 'أضف إلى المفضلة';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get noFavoritesTitle => 'لا توجد مفضلة بعد';

  @override
  String get noFavoritesBody => 'اضغط على القلب في أي قطعة لحفظها هنا.';
}
