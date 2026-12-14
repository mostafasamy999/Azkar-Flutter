import 'package:flutter_test/flutter_test.dart';
import 'package:sahih_azkar/features/tasbeeh/data/datasources/tasbeeh_local_datasource.dart';
import 'package:sahih_azkar/features/tasbeeh/presentation/bloc/tasbeeh_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('TasbeehCubit rolls over rounds, persists state, and toggles blind mode', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final ds = TasbeehLocalDataSource(prefs: prefs);

    final cubit = TasbeehCubit(
      dataSource: ds,
      nowProvider: () => DateTime(2026, 12, 14, 10, 0),
    );
    cubit.load();
    await cubit.selectTarget(2);

    expect(await cubit.increment(), false);
    expect(cubit.state.count, 1);
    expect(cubit.state.rounds, 0);

    expect(await cubit.increment(), true);
    expect(cubit.state.count, 0);
    expect(cubit.state.rounds, 1);
    expect(cubit.state.totalToday, 2);

    cubit.toggleBlindMode();
    expect(cubit.state.blindMode, true);

    final restored = TasbeehCubit(
      dataSource: ds,
      nowProvider: () => DateTime(2026, 12, 14, 11, 0),
    );
    restored.load();
    expect(restored.state.rounds, 1);
    expect(restored.state.totalToday, 2);
    expect(restored.state.target, 2);

    await cubit.close();
    await restored.close();
  });
}
