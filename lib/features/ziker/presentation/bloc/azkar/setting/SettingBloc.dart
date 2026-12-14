import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/strings/failures.dart';
import '../../../../domain/entities/Setting.dart';
import '../../../../domain/usecases/GetOldSettingUsecase.dart';
import '../../../../domain/usecases/SetNewSettingUsecase.dart';

part 'SettingEvent.dart';
part 'SettingState.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  final GetOldSettingUsecase getSettingUsecase;
  final UpdateSettingUsecase updateSettingUsecase;

  SettingBloc({
    required this.getSettingUsecase,
    required this.updateSettingUsecase,
  }) : super(SettingInitial()) {
    on<GetOldSettingEvent>(_onLoadSetting);
    on<UpdateSettingEvent>(_onUpdateSetting);
  }

  /// Called at app startup to load persisted user preferences (or defaults).
  Future<void> _onLoadSetting(
    GetOldSettingEvent event,
    Emitter<SettingState> emit,
  ) async {
    emit(LoadingSettingState());
    final result = await getSettingUsecase();
    result.fold(
      (failure) {
        if (failure is EmptyCacheFailure) {
          emit(LoadedSettingState(setting: Setting.defaults()));
        } else {
          emit(ErrorSettingState(message: _mapFailureToMessage(failure)));
        }
      },
      (setting) => emit(LoadedSettingState(setting: setting)),
    );
  }

  /// Called whenever the user changes a preference in the Settings sheet.
  Future<void> _onUpdateSetting(
    UpdateSettingEvent event,
    Emitter<SettingState> emit,
  ) async {
    emit(LoadedSettingState(setting: event.setting));
    final result = await updateSettingUsecase(event.setting);
    result.fold(
      (failure) =>
          emit(ErrorSettingState(message: _mapFailureToMessage(failure))),
      (_) {},
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      ServerFailure() => SERVER_FAILURE_MESSAGE,
      EmptyCacheFailure() => EMPTY_CACHE_FAILURE_MESSAGE,
      OfflineFailure() => OFFLINE_FAILURE_MESSAGE,
      _ => 'Unexpected Error , Please try again later .',
    };
  }
}
