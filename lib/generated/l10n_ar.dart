// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class SAr extends S {
  SAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'صحيح الأذكار';

  @override
  String get appSubtitle => 'محتوى فضيلة الشيخ د. وليد بن أمين الرفاعي';

  @override
  String get navToday => 'اليوم';

  @override
  String get navLibrary => 'المكتبة';

  @override
  String get navMesbaha => 'المسبحة';

  @override
  String get navPrayer => 'المواقيت';

  @override
  String get navCalendar => 'التقويم';

  @override
  String get searchTooltip => 'البحث الشامل';

  @override
  String get settingsTooltip => 'التنبيهات والتفضيلات';

  @override
  String get nextPrayerLabel => 'الصلاة القادمة';

  @override
  String get remainingLabel => 'متبقي';

  @override
  String adhanAt(Object time) {
    return 'الأذان $time';
  }

  @override
  String get prayerLocationFallback => 'مواقيت الصلاة';

  @override
  String get prayerLoading => 'جاري تحديث مواقيت الصلاة...';

  @override
  String get prayerTapToLoad => 'اضغط لعرض مواقيت الصلاة وتحديد موقعك';

  @override
  String get dueWirdTag => 'ورد الوقت الآن';

  @override
  String get openAll => 'فتح الكل';

  @override
  String tapToCountQuick(Object repeatLabel) {
    return 'انقر للعد السريع ($repeatLabel)';
  }

  @override
  String get wirdCompleted => 'أتممت هذا الذكر بحمد الله';

  @override
  String get quickAccessSection => 'وصول سريع';

  @override
  String get journeyTitle => 'الحج والعمرة';

  @override
  String get journeySubtitle => 'رحلة المناسك والسفر';

  @override
  String get booksTitle => 'الكتب والدروس';

  @override
  String get booksSubtitle => 'مجلدات وصوتيات الشيخ';

  @override
  String get willTitle => 'وصيتي';

  @override
  String get willSubtitle => 'الوصية الشرعية';

  @override
  String get aboutTitle => 'عن التطبيق';

  @override
  String get aboutSubtitle => 'د. وليد الرفاعي';

  @override
  String get catDailyAzkar => 'الأذكار اليومية';

  @override
  String get catSalawat => 'القراءة في الصلوات';

  @override
  String get catHajj => 'دليل الحج';

  @override
  String get catOmra => 'دليل العمرة';

  @override
  String itemsCount(Object count) {
    return '$count ذكر';
  }

  @override
  String get importantRite => 'منسك رئيسي';

  @override
  String get readerModeLabel => 'وضع القراءة';

  @override
  String get readQuranAyahs => 'قراءة الآيات في القرآن';

  @override
  String footnoteTitle(Object number) {
    return 'التخريج والحاشية ($number)';
  }

  @override
  String get isnadTitle => 'التخريج والسند';

  @override
  String get shareTooltip => 'مشاركة';

  @override
  String get copyTooltip => 'نسخ';

  @override
  String get copiedMessage => 'تم النسخ إلى الحافظة';

  @override
  String get resetCounterTooltip => 'إعادة العد';

  @override
  String get counterDone => 'تم بحمد الله';

  @override
  String get tapToCount => 'اضغط للعد';

  @override
  String get searchHint => 'ابحث في الأذكار والأدعية بدون تشكيل...';

  @override
  String get searchScopeAll => 'الكل';

  @override
  String get searchInitialTitle => 'ابحث في صحيح الأذكار';

  @override
  String get searchInitialSubtitle =>
      'بحث ذكي بدون تشكيل — جرّب: اية الكرسي، استغفار، التروية';

  @override
  String get searchTooShort => 'اكتب حرفين على الأقل للبحث';

  @override
  String searchNoResults(Object query) {
    return 'لا توجد نتائج لـ «$query»';
  }

  @override
  String get searchFieldZikerTitle => 'عنوان الباب';

  @override
  String get searchFieldHadithTitle => 'عنوان الذكر';

  @override
  String get searchFieldHadithContent => 'متن الذكر';

  @override
  String get clearSearchTooltip => 'مسح البحث';

  @override
  String get mesbahaTitle => 'المسبحة الإلكترونية';

  @override
  String get mesbahaPhraseSubhanAllah => 'سبحان الله';

  @override
  String get mesbahaPhraseAlhamdulillah => 'الحمد لله';

  @override
  String get mesbahaPhraseAllahuAkbar => 'الله أكبر';

  @override
  String get mesbahaPhraseLaIlahaIllaAllah => 'لا إله إلا الله وحده لا شريك له';

  @override
  String get mesbahaTargetOpen => 'مفتوح';

  @override
  String mesbahaRoundLabel(Object round) {
    return 'الجولة $round';
  }

  @override
  String mesbahaTotalToday(Object total) {
    return 'الإجمالي اليوم: $total';
  }

  @override
  String get mesbahaBlindMode => 'المسبحة العمياء';

  @override
  String get mesbahaBlindModeHint =>
      'المس أي مكان في الشاشة للعد — اسحب أو اضغط إغلاق للعودة';

  @override
  String get mesbahaExitBlindMode => 'خروج';

  @override
  String get mesbahaResetConfirm => 'إعادة تصفير العداد';

  @override
  String get prayerScreenTitle => 'مواقيت الصلاة';

  @override
  String get prayerRefreshTooltip => 'تحديث المواقيت';

  @override
  String get prayerOfflineCacheNote =>
      'معروضة من الذاكرة المحلية (وضع أوفلاين)';

  @override
  String prayerMethodLabel(Object method) {
    return 'طريقة الحساب: $method';
  }

  @override
  String get retryAction => 'إعادة المحاولة';

  @override
  String get settingsTitle => 'التفضيلات والتنبيهات';

  @override
  String get settingsReadingScale => 'حجم خط القراءة';

  @override
  String get settingsScaleSmall => 'صغير';

  @override
  String get settingsScaleMedium => 'متوسط';

  @override
  String get settingsScaleLarge => 'كبير';

  @override
  String get settingsPreviewText =>
      'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ';

  @override
  String get settingsThemeTitle => 'المظهر';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'ليلي';

  @override
  String get settingsCounterSection => 'العدّاد والتفاعل';

  @override
  String get settingsSound => 'صوت التكرار';

  @override
  String get settingsVibration => 'الاهتزاز';

  @override
  String get settingsAutoAdvance => 'الانتقال التلقائي للذكر التالي';

  @override
  String get settingsRemindersSection => 'تنبيهات الأذكار اليومية';

  @override
  String get settingsReminderWakeUp => 'أذكار الاستيقاظ';

  @override
  String get settingsReminderMorning => 'أذكار الصباح';

  @override
  String get settingsReminderEvening => 'أذكار المساء';

  @override
  String get settingsReminderSleep => 'أذكار النوم';

  @override
  String get willHeader => 'هذه وصيتي';

  @override
  String get aboutHeader => 'عن التطبيق والمؤلف';

  @override
  String get aboutAuthorName => 'فضيلة الشيخ الدكتور / أبو وسام وليد الرفاعي';

  @override
  String get aboutIntro =>
      'الحمد لله رب العالمين والصلاة والسلام على رسول الله صلى الله عليه وسلم وبعد:\nفهذا تطبيق صحيح الأذكار وهو مأخوذ من مؤلفات:';

  @override
  String get aboutOutro =>
      'كما نرحب بالاقتراحات والملاحظات عبر صفحة الشيخ.\nندعو الله عز وجل أن يتقبل منا هذا العمل وينفعنا وإياكم به. رجاءً لا تنسونا من صالح دعائكم وساهموا معنا في نشر تطبيق صحيح الأذكار والأدعية النبوية.';

  @override
  String get aboutFacebookButton => 'صفحة الشيخ على فيسبوك';

  @override
  String get quranSheetTitle => 'الآيات القرآنية';

  @override
  String surahPrefix(Object name) {
    return 'سورة $name';
  }

  @override
  String get journeyHajjTab => 'مناسك الحج';

  @override
  String get journeyOmraTab => 'مناسك العمرة';

  @override
  String get backTooltip => 'رجوع';

  @override
  String get closeTooltip => 'إغلاق';

  @override
  String get errorGeneric => 'حدث خطأ غير متوقع، حاول مرة أخرى';

  @override
  String get emptyGeneric => 'لا توجد عناصر للعرض حالياً';

  @override
  String get routeNotFound => 'الصفحة غير موجودة';

  @override
  String get updateAvailableTitle => 'تحديث جديد متاح';

  @override
  String get updateAvailableBody =>
      'يتوفر إصدار أحدث من تطبيق صحيح الأذكار. يُنصح بالتحديث للحصول على أحدث التحسينات.';

  @override
  String get updateNow => 'تحديث الآن';

  @override
  String get updateLater => 'لاحقاً';

  @override
  String get quranTitle => 'القرآن الكريم';

  @override
  String get quranSubtitle => 'المصحف الشريف — ٦٠٤ صفحة';

  @override
  String get quranResumeTag => 'آخر موضع قراءة';

  @override
  String get quranResumeTitle => 'متابعة القراءة';

  @override
  String get quranStartTitle => 'ابدأ قراءة القرآن الكريم';

  @override
  String get quranStartSubtitle => 'افتح الفهرس أو ابدأ من الصفحة ١';

  @override
  String quranPageLabel(Object page) {
    return 'صفحة $page';
  }

  @override
  String quranJuzLabel(Object juz) {
    return 'الجزء $juz';
  }

  @override
  String get quranSurahsTab => 'السور';

  @override
  String get quranJuzTab => 'الأجزاء';

  @override
  String get quranSearchSurahHint => 'ابحث باسم السورة...';

  @override
  String quranAyahsCount(Object count) {
    return '$count آية';
  }

  @override
  String get quranMakkah => 'مكية';

  @override
  String get quranMadinah => 'مدنية';

  @override
  String get quranBookmarkTooltip => 'حفظ علامة الصفحة';

  @override
  String get quranBookmarkedBadge => 'علامة محفوظة';

  @override
  String get quranIndexTooltip => 'فهرس السور والأجزاء';

  @override
  String get quranToggleModeTooltip => 'تبديل بين المصحف المصور والنصي';
}
