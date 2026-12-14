import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/features/ziker/data/datasources/ziker_progress_local_datasource.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('ZikerProgressCubit increments, caps at target, persists, and resets on new day', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final ds = ZikerProgressLocalDataSource(prefs: prefs);

    var now = DateTime(2026, 12, 14, 9, 0);
    final cubit = ZikerProgressCubit(dataSource: ds, nowProvider: () => now);
    cubit.load();

    expect(await cubit.increment(zikerId: 1, hadithIndex: 0, repeatTarget: 2), false);
    expect(cubit.state.countFor(1, 0), 1);

    expect(await cubit.increment(zikerId: 1, hadithIndex: 0, repeatTarget: 2), true);
    expect(cubit.state.countFor(1, 0), 2);

    // Capped at repeatTarget
    expect(await cubit.increment(zikerId: 1, hadithIndex: 0, repeatTarget: 2), false);
    expect(cubit.state.countFor(1, 0), 2);

    // Restores persisted counts on same day
    final cubit2 = ZikerProgressCubit(dataSource: ds, nowProvider: () => now);
    cubit2.load();
    expect(cubit2.state.countFor(1, 0), 2);

    // Resets on next day
    now = DateTime(2026, 12, 15, 6, 0);
    final cubit3 = ZikerProgressCubit(dataSource: ds, nowProvider: () => now);
    cubit3.load();
    expect(cubit3.state.countFor(1, 0), 0);

    await cubit.close();
    await cubit2.close();
    await cubit3.close();
  });
}
