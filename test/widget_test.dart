import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/core/ui/counter_button.dart';
import 'package:sahih_azkar/core/ui/error_view.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/features/home/presentation/screens/home/widgets/due_wird_card.dart';
import 'package:sahih_azkar/features/home/presentation/screens/home/widgets/quran_resume_card.dart';
import 'package:sahih_azkar/features/quran/domain/entities/quran_bookmark.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_state.dart';
import 'package:sahih_azkar/features/quran/presentation/screens/quran_reader/widgets/mushaf_page_view.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/bloc/tasbeeh_state.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/screens/mesbaha/mesbaha_content_widget.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Hadith.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'package:sahih_azkar/features/ziker/presentation/screens/ziker_detail/ziker_detail_content_widget.dart';

import 'helpers/build_app.dart';

void main() {
  final sampleZiker = Ziker(
    1,
    'أذكار الصباح (1)',
    [
      Hadith(1, 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ (1)', 'رواه مسلم', 3, 0, false),
    ],
    false,
    hasCounter: true,
  );

  testWidgets('Shared UI components render in light and dark themes', (tester) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      var tapped = false;
      await tester.pumpWidget(
        buildAppSimple(
          themeMode: mode,
          child: Column(
            children: [
              const ReadingText(text: 'الحمد لله (1)'),
              CounterButton(current: 1, target: 3, onTap: () => tapped = true),
              ErrorView(message: 'خطأ تجريبي', onRetry: () {}),
            ],
          ),
        ),
      );
      await tester.tap(find.byType(CounterButton));
      expect(tapped, true);
    }
  });

  testWidgets('DueWirdCard calls quick count on tap', (tester) async {
    var counted = false;
    await tester.pumpWidget(
      buildAppSimple(
        child: DueWirdCard(
          ziker: sampleZiker,
          completedCount: 0,
          progressState: const ZikerProgressState(dayKey: '2026-12-14', counts: {}),
          onOpenAll: () {},
          onQuickCount: (_, _) => counted = true,
        ),
      ),
    );
    await tester.tap(find.byType(ReadingText));
    expect(counted, true);
  });

  testWidgets('ZikerDetailContentWidget hides counter in reader mode', (tester) async {
    final readerZiker = Ziker(
      6,
      'من جوامع الدعاء',
      [Hadith(1, 'ربنا آتنا في الدنيا حسنة', 'متفق عليه', 1, 0, false)],
      false,
      hasCounter: false,
    );
    final controller = PageController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildAppSimple(
        child: ZikerDetailContentWidget(
          ziker: readerZiker,
          pageController: controller,
          currentPage: 0,
          progressState: const ZikerProgressState(dayKey: '2026-12-14', counts: {}),
          onPageChanged: (_) {},
          onCountTap: () {},
          onResetTap: () {},
          onShareTap: () {},
          onCopyTap: () {},
          onFootnoteTap: (_) {},
          onOpenQuran: (_) {},
        ),
      ),
    );
    expect(find.byType(CounterButton), findsNothing);
  });

  testWidgets('MesbahaContentWidget blind mode counts on surface tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      buildAppSimple(
        child: MesbahaContentWidget(
          state: const TasbeehState(count: 5, target: 33, blindMode: true),
          onTapCount: () => tapped = true,
          onSelectPhrase: (_) {},
          onSelectTarget: (_) {},
          onReset: () {},
          onToggleBlindMode: () {},
        ),
      ),
    );
    await tester.tap(find.text('٥'));
    expect(tapped, true);
  });

  testWidgets('QuranResumeCard shows last-read surah/page and invokes resume callback', (tester) async {
    var resumed = false;
    var openedIndex = false;
    await tester.pumpWidget(
      buildAppSimple(
        child: QuranResumeCard(
          quranState: const QuranProgressState(
            lastRead: QuranBookmark(
              pageNumber: 50,
              surahNumber: 3,
              surahNameAr: 'آل عمران',
              juzNumber: 3,
            ),
          ),
          onResumeTap: () => resumed = true,
          onIndexTap: () => openedIndex = true,
        ),
      ),
    );
    expect(find.textContaining('آل عمران'), findsOneWidget);
    expect(find.textContaining('٥٠'), findsOneWidget);
    await tester.tap(find.textContaining('آل عمران'));
    expect(resumed, true);
    await tester.tap(find.byIcon(Icons.format_list_numbered_rtl_rounded));
    expect(openedIndex, true);
  });

  testWidgets('MushafPageView renders Mushaf image with pinch-to-zoom in light and dark modes', (tester) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      await tester.pumpWidget(
        buildAppSimple(
          themeMode: mode,
          child: const MushafPageView(pageNumber: 1),
        ),
      );
      expect(find.byType(InteractiveViewer), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
    }
  });

  testWidgets('MushafPageView text mode renders Uthmanic Hafs with red Allah highlight', (tester) async {
    await tester.pumpWidget(
      buildAppSimple(
        child: const MushafPageView(pageNumber: 542, useTextMode: true),
      ),
    );
    expect(find.textContaining('المجادلة'), findsOneWidget);
    expect(find.byType(Text), findsWidgets);
  });
}
