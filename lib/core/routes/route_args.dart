import '../../features/ziker/domain/entities/Ziker.dart';

class ZikerDetailArgs {
  const ZikerDetailArgs({
    required this.ziker,
    required this.categoryType,
    this.initialPage = 0,
  });

  final Ziker ziker;
  final int categoryType;
  final int initialPage;
}

class SearchArgs {
  const SearchArgs({this.initialScope = 0});

  /// 0 = all, 1 = daily azkar, 2 = salawat, 3 = hajj, 4 = omra
  final int initialScope;
}

class QuranReaderArgs {
  const QuranReaderArgs({required this.initialPage});

  final int initialPage;
}
