import 'package:equatable/equatable.dart';

class QuranBookmark extends Equatable {
  const QuranBookmark({
    required this.pageNumber,
    required this.surahNumber,
    required this.surahNameAr,
    required this.juzNumber,
    this.updatedAt,
  });

  final int pageNumber;
  final int surahNumber;
  final String surahNameAr;
  final int juzNumber;
  final DateTime? updatedAt;

  QuranBookmark copyWith({
    int? pageNumber,
    int? surahNumber,
    String? surahNameAr,
    int? juzNumber,
    DateTime? updatedAt,
  }) {
    return QuranBookmark(
      pageNumber: pageNumber ?? this.pageNumber,
      surahNumber: surahNumber ?? this.surahNumber,
      surahNameAr: surahNameAr ?? this.surahNameAr,
      juzNumber: juzNumber ?? this.juzNumber,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        pageNumber,
        surahNumber,
        surahNameAr,
        juzNumber,
        updatedAt,
      ];
}
