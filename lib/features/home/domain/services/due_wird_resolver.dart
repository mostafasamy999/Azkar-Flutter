import '../../../prayer_times/domain/entities/DailyPrayerTimes.dart';

/// Resolves which daily wird ziker ID is due right now:
/// - 1: أذكار الصباح (Fajr → Asr, or 04:00–15:00)
/// - 2: أذكار المساء (Asr → Isha, or 15:00–20:00)
/// - 3: أذكار النوم  (Isha → Fajr, or 20:00–04:00)
class DueWirdResolver {
  const DueWirdResolver();

  static const int morningZikerId = 1;
  static const int eveningZikerId = 2;
  static const int sleepZikerId = 3;

  int resolve({
    required DateTime now,
    DailyPrayerTimes? prayerTimes,
  }) {
    if (prayerTimes != null) {
      final fajr = _findSlot(prayerTimes, 'Fajr');
      final asr = _findSlot(prayerTimes, 'Asr');
      final isha = _findSlot(prayerTimes, 'Isha');

      if (fajr != null && asr != null && isha != null) {
        if (!now.isBefore(fajr) && now.isBefore(asr)) {
          return morningZikerId;
        }
        if (!now.isBefore(asr) && now.isBefore(isha)) {
          return eveningZikerId;
        }
        return sleepZikerId;
      }
    }

    final hour = now.hour;
    if (hour >= 4 && hour < 15) return morningZikerId;
    if (hour >= 15 && hour < 20) return eveningZikerId;
    return sleepZikerId;
  }

  DateTime? _findSlot(DailyPrayerTimes times, String key) {
    for (final slot in times.slots) {
      if (slot.key == key) return slot.time;
    }
    return null;
  }
}
