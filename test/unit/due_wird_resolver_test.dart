import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/features/home/domain/services/due_wird_resolver.dart';
import 'package:sahih_azkar/features/prayer_times/domain/entities/DailyPrayerTimes.dart';

void main() {
  const resolver = DueWirdResolver();

  DailyPrayerTimes sampleTimes() {
    return DailyPrayerTimes(
      slots: [
        PrayerSlot(key: 'Fajr', nameAr: 'الفجر', time: DateTime(2026, 12, 14, 5, 10)),
        PrayerSlot(key: 'Sunrise', nameAr: 'الشروق', time: DateTime(2026, 12, 14, 6, 40), isPrayer: false),
        PrayerSlot(key: 'Dhuhr', nameAr: 'الظهر', time: DateTime(2026, 12, 14, 11, 50)),
        PrayerSlot(key: 'Asr', nameAr: 'العصر', time: DateTime(2026, 12, 14, 14, 40)),
        PrayerSlot(key: 'Maghrib', nameAr: 'المغرب', time: DateTime(2026, 12, 14, 17, 0)),
        PrayerSlot(key: 'Isha', nameAr: 'العشاء', time: DateTime(2026, 12, 14, 18, 25)),
      ],
      hijriDate: '5 جمادى الآخرة 1448',
      gregorianDate: '14 Dec 2026',
      methodName: 'Egyptian',
    );
  }

  group('DueWirdResolver with prayer times', () {
    test('returns morning wird between Fajr and Asr', () {
      expect(
        resolver.resolve(now: DateTime(2026, 12, 14, 8, 0), prayerTimes: sampleTimes()),
        DueWirdResolver.morningZikerId,
      );
    });

    test('returns evening wird between Asr and Isha', () {
      expect(
        resolver.resolve(now: DateTime(2026, 12, 14, 16, 0), prayerTimes: sampleTimes()),
        DueWirdResolver.eveningZikerId,
      );
    });

    test('returns sleep wird after Isha and before Fajr', () {
      expect(
        resolver.resolve(now: DateTime(2026, 12, 14, 21, 0), prayerTimes: sampleTimes()),
        DueWirdResolver.sleepZikerId,
      );
      expect(
        resolver.resolve(now: DateTime(2026, 12, 14, 2, 30), prayerTimes: sampleTimes()),
        DueWirdResolver.sleepZikerId,
      );
    });
  });

  group('DueWirdResolver fallback without prayer times', () {
    test('maps fixed clock windows', () {
      expect(resolver.resolve(now: DateTime(2026, 12, 14, 6, 0)), DueWirdResolver.morningZikerId);
      expect(resolver.resolve(now: DateTime(2026, 12, 14, 17, 0)), DueWirdResolver.eveningZikerId);
      expect(resolver.resolve(now: DateTime(2026, 12, 14, 22, 0)), DueWirdResolver.sleepZikerId);
      expect(resolver.resolve(now: DateTime(2026, 12, 14, 1, 0)), DueWirdResolver.sleepZikerId);
    });
  });
}
