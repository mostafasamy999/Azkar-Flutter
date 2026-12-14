import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/Setting.dart';
import '../../domain/repositories/SettingRepository.dart';
import '../datasources/SettingDataSorce.dart';
import '../models/SettingModel.dart';

class SettingRepositoryImpl implements SettingRepository {
  final SettingDataSource settingDataSource;

  SettingRepositoryImpl({required this.settingDataSource});

  @override
  Future<Either<Failure, SettingResponse>> getOldSetting() async {
    try {
      final local = await settingDataSource.getOldSetting();
      return Right(local);
    } on EmptyCacheException {
      return Left(EmptyCacheFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateSetting(Setting setting) async {
    try {
      await settingDataSource.updateSetting(SettingResponse.fromEntity(setting));
      return const Right(unit);
    } catch (e) {
      return Left(UnKnownFailure(message: e.toString()));
    }
  }
}
