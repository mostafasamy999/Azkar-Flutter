import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'features/prayer_times/data/datasources/PrayerTimesByLocationDataSource.dart';
import 'features/prayer_times/data/repositories/LocationPrayerTimesRepositoryImpl.dart';
import 'features/prayer_times/domain/repositories/LocationPrayerTimesRepository.dart';
import 'features/prayer_times/domain/usecases/GetTodayPrayerTimesUsecase.dart';
import 'features/prayer_times/presentation/bloc/PrayerTimesScreenCubit.dart';
import 'features/quran/data/datasources/quran_progress_local_datasource.dart';
import 'features/quran/presentation/bloc/quran_progress_cubit.dart';
import 'features/tasbeeh/data/datasources/tasbeeh_local_datasource.dart';
import 'features/tasbeeh/presentation/bloc/tasbeeh_cubit.dart';
import 'features/ziker/data/datasources/SettingDataSorce.dart';
import 'features/ziker/data/datasources/ZikerLocalDataSource.dart';
import 'features/ziker/data/datasources/ziker_progress_local_datasource.dart';
import 'features/ziker/data/repositories/SettingRepositoryImpl.dart';
import 'features/ziker/data/repositories/ZikerRepositoryImpl.dart';
import 'features/ziker/domain/repositories/SettingRepository.dart';
import 'features/ziker/domain/repositories/ZikerRepository.dart';
import 'features/ziker/domain/usecases/GetAzkarWithoutPrayUsecase.dart';
import 'features/ziker/domain/usecases/GetHaijAzkarUsecase.dart';
import 'features/ziker/domain/usecases/GetOldSettingUsecase.dart';
import 'features/ziker/domain/usecases/GetOmraAzkarUsecase.dart';
import 'features/ziker/domain/usecases/GetPrayAzkarUsecase.dart';
import 'features/ziker/domain/usecases/SetNewSettingUsecase.dart';
import 'features/ziker/presentation/bloc/azkar/azkar/AzkarBloc.dart';
import 'features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'features/ziker/presentation/bloc/search/SearchCubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoCs & Cubits
  sl.registerFactory(
    () => AzkarBloc(
      getZikerListWithoutPrayHaijOmraUseCase: sl(),
      getPrayAzkarUseCase: sl(),
      getHaijAzkarUseCase: sl(),
      getOmraAzkarUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => SettingBloc(getSettingUsecase: sl(), updateSettingUsecase: sl()),
  );
  sl.registerFactory(() => ZikerProgressCubit(dataSource: sl()));
  sl.registerFactory(() => TasbeehCubit(dataSource: sl()));
  sl.registerFactory(() => QuranProgressCubit(dataSource: sl()));
  sl.registerFactory(() => SearchCubit());
  sl.registerFactory(() => PrayerTimesScreenCubit(getTodayPrayerTimes: sl()));

  // Usecases
  sl.registerLazySingleton(() => GetPrayAzkarUseCase(sl()));
  sl.registerLazySingleton(() => GetZikerListWithoutPrayUseCase(sl()));
  sl.registerLazySingleton(() => GetOldSettingUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSettingUsecase(sl()));
  sl.registerLazySingleton(() => GetHaijAzkarUseCase(sl()));
  sl.registerLazySingleton(() => GetOmraAzkarUseCase(sl()));
  sl.registerLazySingleton(() => GetTodayPrayerTimesUsecase(sl()));

  // Repositories
  sl.registerLazySingleton<ZikerRepository>(
    () => Zikerrepositoryimpl(zikerDataSource: sl()),
  );
  sl.registerLazySingleton<SettingRepository>(
    () => SettingRepositoryImpl(settingDataSource: sl()),
  );
  sl.registerLazySingleton<LocationPrayerTimesRepository>(
    () => LocationPrayerTimesRepositoryImpl(dataSource: sl()),
  );

  // Datasources
  sl.registerLazySingleton<ZikerLocalDataSource>(
    () => ZikerLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<SettingDataSource>(
    () => SettingDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<ZikerProgressLocalDataSource>(
    () => ZikerProgressLocalDataSource(prefs: sl()),
  );
  sl.registerLazySingleton<TasbeehLocalDataSource>(
    () => TasbeehLocalDataSource(prefs: sl()),
  );
  sl.registerLazySingleton<QuranProgressLocalDataSource>(
    () => QuranProgressLocalDataSource(prefs: sl()),
  );
  sl.registerLazySingleton<PrayerTimesByLocationDataSource>(
    () => PrayerTimesByLocationDataSourceImpl(client: sl(), prefs: sl()),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
}
