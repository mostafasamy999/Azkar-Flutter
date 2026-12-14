import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/datasources/ziker_progress_local_datasource.dart';
import '../../../domain/entities/Ziker.dart';
import 'ziker_progress_state.dart';

class ZikerProgressCubit extends Cubit<ZikerProgressState> {
  ZikerProgressCubit({
    required this.dataSource,
    DateTime Function()? nowProvider,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(ZikerProgressState(dayKey: _formatDay((nowProvider ?? DateTime.now)()), counts: const {}));

  final ZikerProgressLocalDataSource dataSource;
  final DateTime Function() _nowProvider;

  static String _formatDay(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  /// Called at app startup (and on resume) to load today's progress or reset at midnight.
  void load() {
    final today = _formatDay(_nowProvider());
    final savedDay = dataSource.loadDayKey();
    if (savedDay == today) {
      emit(ZikerProgressState(dayKey: today, counts: dataSource.loadCounts()));
    } else {
      emit(ZikerProgressState(dayKey: today, counts: const {}));
      dataSource.save(today, const {});
    }
  }

  /// Called when the user taps to count a hadith on Home inline card or ZikerDetailScreen.
  Future<bool> increment({
    required int zikerId,
    required int hadithIndex,
    required int repeatTarget,
  }) async {
    final today = _formatDay(_nowProvider());
    final baseCounts = state.dayKey == today ? state.counts : const <String, int>{};
    final key = '$zikerId-$hadithIndex';
    final current = baseCounts[key] ?? 0;
    if (repeatTarget > 0 && current >= repeatTarget) {
      return false;
    }

    final next = current + 1;
    final updated = Map<String, int>.from(baseCounts)..[key] = next;
    emit(ZikerProgressState(dayKey: today, counts: updated));
    await dataSource.save(today, updated);
    return repeatTarget > 0 && next >= repeatTarget;
  }

  /// Called when the user taps the reset button on ZikerDetailScreen.
  Future<void> resetZiker(int zikerId) async {
    final today = _formatDay(_nowProvider());
    final prefix = '$zikerId-';
    final updated = Map<String, int>.from(state.counts)
      ..removeWhere((key, _) => key.startsWith(prefix));
    emit(ZikerProgressState(dayKey: today, counts: updated));
    await dataSource.save(today, updated);
  }

  int completedFor(Ziker ziker) {
    var done = 0;
    for (var i = 0; i < ziker.arr.length; i++) {
      final target = ziker.arr[i].no_repeat;
      if (state.countFor(ziker.id, i) >= target) {
        done++;
      }
    }
    return done;
  }
}
