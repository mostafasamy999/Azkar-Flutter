import 'package:equatable/equatable.dart';

class ZikerProgressState extends Equatable {
  const ZikerProgressState({
    required this.dayKey,
    required this.counts,
  });

  final String dayKey;
  final Map<String, int> counts;

  int countFor(int zikerId, int hadithIndex) =>
      counts['$zikerId-$hadithIndex'] ?? 0;

  @override
  List<Object?> get props => [dayKey, counts];
}
