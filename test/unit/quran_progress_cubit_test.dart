import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/features/quran/data/datasources/quran_progress_local_datasource.dart';
import 'package:sahih_azkar/features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('QuranProgressCubit records page, resolves surah/juz, persists, and toggles bookmark', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final ds = QuranProgressLocalDataSource(prefs: prefs);

    final cubit = QuranProgressCubit(
      dataSource: ds,
      nowProvider: () => DateTime(2026, 12, 14, 13, 30),
    );
    cubit.load();
    expect(cubit.state.hasLastRead, false);

    // Page 2 starts Surah Al-Baqarah (surah 2), Juz 1
    await cubit.recordPage(2);
    expect(cubit.state.lastRead?.pageNumber, 2);
    expect(cubit.state.lastRead?.surahNumber, 2);
    expect(cubit.state.lastRead?.juzNumber, 1);

    await cubit.toggleBookmark(2);
    expect(cubit.state.bookmarkedPage, 2);

    // Restores persisted lastRead and bookmark
    final restored = QuranProgressCubit(dataSource: ds);
    restored.load();
    expect(restored.state.lastRead?.pageNumber, 2);
    expect(restored.state.bookmarkedPage, 2);

    // Toggling same page clears bookmark
    await restored.toggleBookmark(2);
    expect(restored.state.bookmarkedPage, isNull);

    await cubit.close();
    await restored.close();
  });
}
