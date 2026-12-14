import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ar.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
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
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[Locale('ar')];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'صحيح الأذكار'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'محتوى فضيلة الشيخ د. وليد بن أمين الرفاعي'**
  String get appSubtitle;

  /// No description provided for @navToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get navToday;

  /// No description provided for @navLibrary.
  ///
  /// In ar, this message translates to:
  /// **'المكتبة'**
  String get navLibrary;

  /// No description provided for @navMesbaha.
  ///
  /// In ar, this message translates to:
  /// **'المسبحة'**
  String get navMesbaha;

  /// No description provided for @navPrayer.
  ///
  /// In ar, this message translates to:
  /// **'المواقيت'**
  String get navPrayer;

  /// No description provided for @navCalendar.
  ///
  /// In ar, this message translates to:
  /// **'التقويم'**
  String get navCalendar;

  /// No description provided for @searchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'البحث الشامل'**
  String get searchTooltip;

  /// No description provided for @settingsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات والتفضيلات'**
  String get settingsTooltip;

  /// No description provided for @nextPrayerLabel.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة'**
  String get nextPrayerLabel;

  /// No description provided for @remainingLabel.
  ///
  /// In ar, this message translates to:
  /// **'متبقي'**
  String get remainingLabel;

  /// No description provided for @adhanAt.
  ///
  /// In ar, this message translates to:
  /// **'الأذان {time}'**
  String adhanAt(Object time);

  /// No description provided for @prayerLocationFallback.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة'**
  String get prayerLocationFallback;

  /// No description provided for @prayerLoading.
  ///
  /// In ar, this message translates to:
  /// **'جاري تحديث مواقيت الصلاة...'**
  String get prayerLoading;

  /// No description provided for @prayerTapToLoad.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لعرض مواقيت الصلاة وتحديد موقعك'**
  String get prayerTapToLoad;

  /// No description provided for @dueWirdTag.
  ///
  /// In ar, this message translates to:
  /// **'ورد الوقت الآن'**
  String get dueWirdTag;

  /// No description provided for @openAll.
  ///
  /// In ar, this message translates to:
  /// **'فتح الكل'**
  String get openAll;

  /// No description provided for @tapToCountQuick.
  ///
  /// In ar, this message translates to:
  /// **'انقر للعد السريع ({repeatLabel})'**
  String tapToCountQuick(Object repeatLabel);

  /// No description provided for @wirdCompleted.
  ///
  /// In ar, this message translates to:
  /// **'أتممت هذا الذكر بحمد الله'**
  String get wirdCompleted;

  /// No description provided for @quickAccessSection.
  ///
  /// In ar, this message translates to:
  /// **'وصول سريع'**
  String get quickAccessSection;

  /// No description provided for @journeyTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحج والعمرة'**
  String get journeyTitle;

  /// No description provided for @journeySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'رحلة المناسك والسفر'**
  String get journeySubtitle;

  /// No description provided for @booksTitle.
  ///
  /// In ar, this message translates to:
  /// **'الكتب والدروس'**
  String get booksTitle;

  /// No description provided for @booksSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مجلدات وصوتيات الشيخ'**
  String get booksSubtitle;

  /// No description provided for @willTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصيتي'**
  String get willTitle;

  /// No description provided for @willSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الوصية الشرعية'**
  String get willSubtitle;

  /// No description provided for @aboutTitle.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق'**
  String get aboutTitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'د. وليد الرفاعي'**
  String get aboutSubtitle;

  /// No description provided for @catDailyAzkar.
  ///
  /// In ar, this message translates to:
  /// **'الأذكار اليومية'**
  String get catDailyAzkar;

  /// No description provided for @catSalawat.
  ///
  /// In ar, this message translates to:
  /// **'القراءة في الصلوات'**
  String get catSalawat;

  /// No description provided for @catHajj.
  ///
  /// In ar, this message translates to:
  /// **'دليل الحج'**
  String get catHajj;

  /// No description provided for @catOmra.
  ///
  /// In ar, this message translates to:
  /// **'دليل العمرة'**
  String get catOmra;

  /// No description provided for @itemsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} ذكر'**
  String itemsCount(Object count);

  /// No description provided for @importantRite.
  ///
  /// In ar, this message translates to:
  /// **'منسك رئيسي'**
  String get importantRite;

  /// No description provided for @readerModeLabel.
  ///
  /// In ar, this message translates to:
  /// **'وضع القراءة'**
  String get readerModeLabel;

  /// No description provided for @readQuranAyahs.
  ///
  /// In ar, this message translates to:
  /// **'قراءة الآيات في القرآن'**
  String get readQuranAyahs;

  /// No description provided for @footnoteTitle.
  ///
  /// In ar, this message translates to:
  /// **'التخريج والحاشية ({number})'**
  String footnoteTitle(Object number);

  /// No description provided for @isnadTitle.
  ///
  /// In ar, this message translates to:
  /// **'التخريج والسند'**
  String get isnadTitle;

  /// No description provided for @shareTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get shareTooltip;

  /// No description provided for @copyTooltip.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get copyTooltip;

  /// No description provided for @copiedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم النسخ إلى الحافظة'**
  String get copiedMessage;

  /// No description provided for @resetCounterTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إعادة العد'**
  String get resetCounterTooltip;

  /// No description provided for @counterDone.
  ///
  /// In ar, this message translates to:
  /// **'تم بحمد الله'**
  String get counterDone;

  /// No description provided for @tapToCount.
  ///
  /// In ar, this message translates to:
  /// **'اضغط للعد'**
  String get tapToCount;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الأذكار والأدعية بدون تشكيل...'**
  String get searchHint;

  /// No description provided for @searchScopeAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get searchScopeAll;

  /// No description provided for @searchInitialTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في صحيح الأذكار'**
  String get searchInitialTitle;

  /// No description provided for @searchInitialSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بحث ذكي بدون تشكيل — جرّب: اية الكرسي، استغفار، التروية'**
  String get searchInitialSubtitle;

  /// No description provided for @searchTooShort.
  ///
  /// In ar, this message translates to:
  /// **'اكتب حرفين على الأقل للبحث'**
  String get searchTooShort;

  /// No description provided for @searchNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج لـ «{query}»'**
  String searchNoResults(Object query);

  /// No description provided for @searchFieldZikerTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الباب'**
  String get searchFieldZikerTitle;

  /// No description provided for @searchFieldHadithTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الذكر'**
  String get searchFieldHadithTitle;

  /// No description provided for @searchFieldHadithContent.
  ///
  /// In ar, this message translates to:
  /// **'متن الذكر'**
  String get searchFieldHadithContent;

  /// No description provided for @clearSearchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get clearSearchTooltip;

  /// No description provided for @mesbahaTitle.
  ///
  /// In ar, this message translates to:
  /// **'المسبحة الإلكترونية'**
  String get mesbahaTitle;

  /// No description provided for @mesbahaPhraseSubhanAllah.
  ///
  /// In ar, this message translates to:
  /// **'سبحان الله'**
  String get mesbahaPhraseSubhanAllah;

  /// No description provided for @mesbahaPhraseAlhamdulillah.
  ///
  /// In ar, this message translates to:
  /// **'الحمد لله'**
  String get mesbahaPhraseAlhamdulillah;

  /// No description provided for @mesbahaPhraseAllahuAkbar.
  ///
  /// In ar, this message translates to:
  /// **'الله أكبر'**
  String get mesbahaPhraseAllahuAkbar;

  /// No description provided for @mesbahaPhraseLaIlahaIllaAllah.
  ///
  /// In ar, this message translates to:
  /// **'لا إله إلا الله وحده لا شريك له'**
  String get mesbahaPhraseLaIlahaIllaAllah;

  /// No description provided for @mesbahaTargetOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح'**
  String get mesbahaTargetOpen;

  /// No description provided for @mesbahaRoundLabel.
  ///
  /// In ar, this message translates to:
  /// **'الجولة {round}'**
  String mesbahaRoundLabel(Object round);

  /// No description provided for @mesbahaTotalToday.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي اليوم: {total}'**
  String mesbahaTotalToday(Object total);

  /// No description provided for @mesbahaBlindMode.
  ///
  /// In ar, this message translates to:
  /// **'المسبحة العمياء'**
  String get mesbahaBlindMode;

  /// No description provided for @mesbahaBlindModeHint.
  ///
  /// In ar, this message translates to:
  /// **'المس أي مكان في الشاشة للعد — اسحب أو اضغط إغلاق للعودة'**
  String get mesbahaBlindModeHint;

  /// No description provided for @mesbahaExitBlindMode.
  ///
  /// In ar, this message translates to:
  /// **'خروج'**
  String get mesbahaExitBlindMode;

  /// No description provided for @mesbahaResetConfirm.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تصفير العداد'**
  String get mesbahaResetConfirm;

  /// No description provided for @prayerScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة'**
  String get prayerScreenTitle;

  /// No description provided for @prayerRefreshTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تحديث المواقيت'**
  String get prayerRefreshTooltip;

  /// No description provided for @prayerOfflineCacheNote.
  ///
  /// In ar, this message translates to:
  /// **'معروضة من الذاكرة المحلية (وضع أوفلاين)'**
  String get prayerOfflineCacheNote;

  /// No description provided for @prayerMethodLabel.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الحساب: {method}'**
  String prayerMethodLabel(Object method);

  /// No description provided for @retryAction.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retryAction;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التفضيلات والتنبيهات'**
  String get settingsTitle;

  /// No description provided for @settingsReadingScale.
  ///
  /// In ar, this message translates to:
  /// **'حجم خط القراءة'**
  String get settingsReadingScale;

  /// No description provided for @settingsScaleSmall.
  ///
  /// In ar, this message translates to:
  /// **'صغير'**
  String get settingsScaleSmall;

  /// No description provided for @settingsScaleMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسط'**
  String get settingsScaleMedium;

  /// No description provided for @settingsScaleLarge.
  ///
  /// In ar, this message translates to:
  /// **'كبير'**
  String get settingsScaleLarge;

  /// No description provided for @settingsPreviewText.
  ///
  /// In ar, this message translates to:
  /// **'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ'**
  String get settingsPreviewText;

  /// No description provided for @settingsThemeTitle.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get settingsThemeTitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In ar, this message translates to:
  /// **'النظام'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In ar, this message translates to:
  /// **'ليلي'**
  String get settingsThemeDark;

  /// No description provided for @settingsCounterSection.
  ///
  /// In ar, this message translates to:
  /// **'العدّاد والتفاعل'**
  String get settingsCounterSection;

  /// No description provided for @settingsSound.
  ///
  /// In ar, this message translates to:
  /// **'صوت التكرار'**
  String get settingsSound;

  /// No description provided for @settingsVibration.
  ///
  /// In ar, this message translates to:
  /// **'الاهتزاز'**
  String get settingsVibration;

  /// No description provided for @settingsAutoAdvance.
  ///
  /// In ar, this message translates to:
  /// **'الانتقال التلقائي للذكر التالي'**
  String get settingsAutoAdvance;

  /// No description provided for @settingsRemindersSection.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات الأذكار اليومية'**
  String get settingsRemindersSection;

  /// No description provided for @settingsReminderWakeUp.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الاستيقاظ'**
  String get settingsReminderWakeUp;

  /// No description provided for @settingsReminderMorning.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الصباح'**
  String get settingsReminderMorning;

  /// No description provided for @settingsReminderEvening.
  ///
  /// In ar, this message translates to:
  /// **'أذكار المساء'**
  String get settingsReminderEvening;

  /// No description provided for @settingsReminderSleep.
  ///
  /// In ar, this message translates to:
  /// **'أذكار النوم'**
  String get settingsReminderSleep;

  /// No description provided for @willHeader.
  ///
  /// In ar, this message translates to:
  /// **'هذه وصيتي'**
  String get willHeader;

  /// No description provided for @aboutHeader.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق والمؤلف'**
  String get aboutHeader;

  /// No description provided for @aboutAuthorName.
  ///
  /// In ar, this message translates to:
  /// **'فضيلة الشيخ الدكتور / أبو وسام وليد الرفاعي'**
  String get aboutAuthorName;

  /// No description provided for @aboutIntro.
  ///
  /// In ar, this message translates to:
  /// **'الحمد لله رب العالمين والصلاة والسلام على رسول الله صلى الله عليه وسلم وبعد:\nفهذا تطبيق صحيح الأذكار وهو مأخوذ من مؤلفات:'**
  String get aboutIntro;

  /// No description provided for @aboutOutro.
  ///
  /// In ar, this message translates to:
  /// **'كما نرحب بالاقتراحات والملاحظات عبر صفحة الشيخ.\nندعو الله عز وجل أن يتقبل منا هذا العمل وينفعنا وإياكم به. رجاءً لا تنسونا من صالح دعائكم وساهموا معنا في نشر تطبيق صحيح الأذكار والأدعية النبوية.'**
  String get aboutOutro;

  /// No description provided for @aboutFacebookButton.
  ///
  /// In ar, this message translates to:
  /// **'صفحة الشيخ على فيسبوك'**
  String get aboutFacebookButton;

  /// No description provided for @quranSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'الآيات القرآنية'**
  String get quranSheetTitle;

  /// No description provided for @surahPrefix.
  ///
  /// In ar, this message translates to:
  /// **'سورة {name}'**
  String surahPrefix(Object name);

  /// No description provided for @journeyHajjTab.
  ///
  /// In ar, this message translates to:
  /// **'مناسك الحج'**
  String get journeyHajjTab;

  /// No description provided for @journeyOmraTab.
  ///
  /// In ar, this message translates to:
  /// **'مناسك العمرة'**
  String get journeyOmraTab;

  /// No description provided for @backTooltip.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get backTooltip;

  /// No description provided for @closeTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get closeTooltip;

  /// No description provided for @errorGeneric.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع، حاول مرة أخرى'**
  String get errorGeneric;

  /// No description provided for @emptyGeneric.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عناصر للعرض حالياً'**
  String get emptyGeneric;

  /// No description provided for @routeNotFound.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة غير موجودة'**
  String get routeNotFound;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث جديد متاح'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In ar, this message translates to:
  /// **'يتوفر إصدار أحدث من تطبيق صحيح الأذكار. يُنصح بالتحديث للحصول على أحدث التحسينات.'**
  String get updateAvailableBody;

  /// No description provided for @updateNow.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الآن'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقاً'**
  String get updateLater;

  /// No description provided for @quranTitle.
  ///
  /// In ar, this message translates to:
  /// **'القرآن الكريم'**
  String get quranTitle;

  /// No description provided for @quranSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'المصحف الشريف — ٦٠٤ صفحة'**
  String get quranSubtitle;

  /// No description provided for @quranResumeTag.
  ///
  /// In ar, this message translates to:
  /// **'آخر موضع قراءة'**
  String get quranResumeTag;

  /// No description provided for @quranResumeTitle.
  ///
  /// In ar, this message translates to:
  /// **'متابعة القراءة'**
  String get quranResumeTitle;

  /// No description provided for @quranStartTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ قراءة القرآن الكريم'**
  String get quranStartTitle;

  /// No description provided for @quranStartSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'افتح الفهرس أو ابدأ من الصفحة ١'**
  String get quranStartSubtitle;

  /// No description provided for @quranPageLabel.
  ///
  /// In ar, this message translates to:
  /// **'صفحة {page}'**
  String quranPageLabel(Object page);

  /// No description provided for @quranJuzLabel.
  ///
  /// In ar, this message translates to:
  /// **'الجزء {juz}'**
  String quranJuzLabel(Object juz);

  /// No description provided for @quranSurahsTab.
  ///
  /// In ar, this message translates to:
  /// **'السور'**
  String get quranSurahsTab;

  /// No description provided for @quranJuzTab.
  ///
  /// In ar, this message translates to:
  /// **'الأجزاء'**
  String get quranJuzTab;

  /// No description provided for @quranSearchSurahHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم السورة...'**
  String get quranSearchSurahHint;

  /// No description provided for @quranAyahsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} آية'**
  String quranAyahsCount(Object count);

  /// No description provided for @quranMakkah.
  ///
  /// In ar, this message translates to:
  /// **'مكية'**
  String get quranMakkah;

  /// No description provided for @quranMadinah.
  ///
  /// In ar, this message translates to:
  /// **'مدنية'**
  String get quranMadinah;

  /// No description provided for @quranBookmarkTooltip.
  ///
  /// In ar, this message translates to:
  /// **'حفظ علامة الصفحة'**
  String get quranBookmarkTooltip;

  /// No description provided for @quranBookmarkedBadge.
  ///
  /// In ar, this message translates to:
  /// **'علامة محفوظة'**
  String get quranBookmarkedBadge;

  /// No description provided for @quranIndexTooltip.
  ///
  /// In ar, this message translates to:
  /// **'فهرس السور والأجزاء'**
  String get quranIndexTooltip;

  /// No description provided for @quranToggleModeTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تبديل بين المصحف المصور والنصي'**
  String get quranToggleModeTooltip;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return SAr();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
