import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran/quran.dart' as quran;

import '../../data/datasources/quran_progress_local_datasource.dart';
import '../../domain/entities/quran_bookmark.dart';
import 'quran_progress_state.dart';

class QuranProgressCubit extends Cubit<QuranProgressState> {
  QuranProgressCubit({
    required this.dataSource,
    DateTime Function()? nowProvider,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(const QuranProgressState());

  final QuranProgressLocalDataSource dataSource;
  final DateTime Function() _nowProvider;

  /// Called at app startup to restore the last read Quran page and bookmark.
  void load() {
    final raw = dataSource.loadLastRead();
    final bookmarked = dataSource.loadBookmarkedPage();
    QuranBookmark? lastRead;

    if (raw != null) {
      final page = (raw['pageNumber'] as num?)?.toInt();
      if (page != null && page >= 1 && page <= quran.totalPagesCount) {
        final updatedIso = raw['updatedAt'] as String?;
        lastRead = _buildBookmark(
          page,
          updatedAt: updatedIso != null ? DateTime.tryParse(updatedIso) : null,
        );
      }
    }

    emit(QuranProgressState(lastRead: lastRead, bookmarkedPage: bookmarked));
  }

  /// Called when the user opens or swipes to a Mushaf page in QuranReaderScreen.
  Future<void> recordPage(int pageNumber) async {
    final safePage = pageNumber.clamp(1, quran.totalPagesCount);
    final bookmark = _buildBookmark(safePage, updatedAt: _nowProvider());
    emit(state.copyWith(lastRead: bookmark));
    await dataSource.saveLastRead({
      'pageNumber': bookmark.pageNumber,
      'surahNumber': bookmark.surahNumber,
      'juzNumber': bookmark.juzNumber,
      'updatedAt': bookmark.updatedAt?.toIso8601String(),
    });
  }

  /// Called when the user taps the bookmark icon on QuranReaderScreen.
  Future<void> toggleBookmark(int pageNumber) async {
    final safePage = pageNumber.clamp(1, quran.totalPagesCount);
    if (state.bookmarkedPage == safePage) {
      emit(state.copyWith(clearBookmark: true));
      await dataSource.saveBookmarkedPage(null);
    } else {
      emit(state.copyWith(bookmarkedPage: safePage));
      await dataSource.saveBookmarkedPage(safePage);
    }
  }

  QuranBookmark _buildBookmark(int pageNumber, {DateTime? updatedAt}) {
    final pageData = quran.getPageData(pageNumber);
    var surahNumber = 1;
    var firstVerse = 1;
    if (pageData.isNotEmpty) {
      final first = pageData.first as Map;
      surahNumber = (first['surah'] as num).toInt();
      firstVerse = (first['start'] as num).toInt();
    }
    return QuranBookmark(
      pageNumber: pageNumber,
      surahNumber: surahNumber,
      surahNameAr: quran.getSurahNameArabic(surahNumber),
      juzNumber: quran.getJuzNumber(surahNumber, firstVerse),
      updatedAt: updatedAt,
    );
  }
}
