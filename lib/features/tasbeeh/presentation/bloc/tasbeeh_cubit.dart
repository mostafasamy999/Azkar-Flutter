import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/tasbeeh_local_datasource.dart';
import 'tasbeeh_state.dart';

class TasbeehCubit extends Cubit<TasbeehState> {
  TasbeehCubit({
    required this.dataSource,
    DateTime Function()? nowProvider,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(const TasbeehState());

  final TasbeehLocalDataSource dataSource;
  final DateTime Function() _nowProvider;

  static String _formatDay(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  /// Called when the Mesbaha tab initializes to restore persisted counter state.
  void load() {
    final today = _formatDay(_nowProvider());
    final raw = dataSource.load();
    if (raw == null) {
      emit(TasbeehState(dayKey: today));
      return;
    }
    final savedDay = raw['dayKey'] as String?;
    final isSameDay = savedDay == today;
    emit(
      TasbeehState(
        count: (raw['count'] as num?)?.toInt() ?? 0,
        phraseIndex: (raw['phraseIndex'] as num?)?.toInt() ?? 0,
        target: (raw['target'] as num?)?.toInt() ?? 33,
        rounds: isSameDay ? ((raw['rounds'] as num?)?.toInt() ?? 0) : 0,
        totalToday: isSameDay ? ((raw['totalToday'] as num?)?.toInt() ?? 0) : 0,
        dayKey: today,
      ),
    );
  }

  /// Called when the user taps the counter button or blind-mode surface.
  /// Returns true if a target round was just completed.
  Future<bool> increment() async {
    final today = _formatDay(_nowProvider());
    final sameDay = state.dayKey == today;
    final nextTotal = (sameDay ? state.totalToday : 0) + 1;
    var nextRounds = sameDay ? state.rounds : 0;
    var nextCount = state.count + 1;
    var completedRound = false;

    if (state.target > 0 && nextCount >= state.target) {
      completedRound = true;
      nextRounds += 1;
      nextCount = 0;
    }

    final updated = state.copyWith(
      count: nextCount,
      rounds: nextRounds,
      totalToday: nextTotal,
      dayKey: today,
    );
    emit(updated);
    await _persist(updated);
    return completedRound;
  }

  /// Called when the user picks a different Tasbeeh phrase chip.
  Future<void> selectPhrase(int index) async {
    final updated = state.copyWith(phraseIndex: index, count: 0);
    emit(updated);
    await _persist(updated);
  }

  /// Called when the user changes the target count (33 / 99 / 100 / 0=open).
  Future<void> selectTarget(int target) async {
    final updated = state.copyWith(target: target, count: 0);
    emit(updated);
    await _persist(updated);
  }

  /// Called when the user taps the reset button on the Mesbaha top bar.
  Future<void> reset() async {
    final updated = state.copyWith(count: 0, rounds: 0);
    emit(updated);
    await _persist(updated);
  }

  /// Called when the user toggles blind mode on/off.
  void toggleBlindMode() {
    emit(state.copyWith(blindMode: !state.blindMode));
  }

  Future<void> _persist(TasbeehState s) {
    return dataSource.save({
      'count': s.count,
      'phraseIndex': s.phraseIndex,
      'target': s.target,
      'rounds': s.rounds,
      'totalToday': s.totalToday,
      'dayKey': s.dayKey,
    });
  }
}
