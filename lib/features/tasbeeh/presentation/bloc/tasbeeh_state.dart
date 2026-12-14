import 'package:equatable/equatable.dart';

class TasbeehState extends Equatable {
  const TasbeehState({
    this.count = 0,
    this.phraseIndex = 0,
    this.target = 33,
    this.rounds = 0,
    this.totalToday = 0,
    this.dayKey = '',
    this.blindMode = false,
  });

  final int count;
  final int phraseIndex;

  /// 0 means open/unlimited mode.
  final int target;
  final int rounds;
  final int totalToday;
  final String dayKey;
  final bool blindMode;

  TasbeehState copyWith({
    int? count,
    int? phraseIndex,
    int? target,
    int? rounds,
    int? totalToday,
    String? dayKey,
    bool? blindMode,
  }) {
    return TasbeehState(
      count: count ?? this.count,
      phraseIndex: phraseIndex ?? this.phraseIndex,
      target: target ?? this.target,
      rounds: rounds ?? this.rounds,
      totalToday: totalToday ?? this.totalToday,
      dayKey: dayKey ?? this.dayKey,
      blindMode: blindMode ?? this.blindMode,
    );
  }

  @override
  List<Object?> get props => [
        count,
        phraseIndex,
        target,
        rounds,
        totalToday,
        dayKey,
        blindMode,
      ];
}
