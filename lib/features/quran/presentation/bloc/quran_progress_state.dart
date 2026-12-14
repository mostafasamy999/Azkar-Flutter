import 'package:equatable/equatable.dart';

import '../../domain/entities/quran_bookmark.dart';

class QuranProgressState extends Equatable {
  const QuranProgressState({
    this.lastRead,
    this.bookmarkedPage,
  });

  final QuranBookmark? lastRead;
  final int? bookmarkedPage;

  bool get hasLastRead => lastRead != null;

  QuranProgressState copyWith({
    QuranBookmark? lastRead,
    int? bookmarkedPage,
    bool clearBookmark = false,
  }) {
    return QuranProgressState(
      lastRead: lastRead ?? this.lastRead,
      bookmarkedPage:
          clearBookmark ? null : (bookmarkedPage ?? this.bookmarkedPage),
    );
  }

  @override
  List<Object?> get props => [lastRead, bookmarkedPage];
}
