import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:temperature/temperature.dart';

part 'temperature_unit_event.dart';
part 'temperature_unit_state.dart';

@injectable
class TemperatureUnitBloc
    extends Bloc<TemperatureUnitEvent, TemperatureUnitState> {
  final GetTemperatureUnitUseCase _getTemperatureUnit;
  final SetTemperatureUnitUseCase _setTemperatureUnit;

  TemperatureUnitBloc(this._getTemperatureUnit, this._setTemperatureUnit)
    : super(const TemperatureUnitState()) {
    on<TemperatureUnitLoadRequested>(_onLoadRequested);
    on<TemperatureUnitSetRequested>(_onSetRequested);
  }

  Future<void> _onLoadRequested(
    TemperatureUnitLoadRequested event,
    Emitter<TemperatureUnitState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final unit = await _getTemperatureUnit.execute();
      emit(state.copyWith(unit: unit, isLoading: false, clearError: true));
    } catch (error) {
      emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
    }
  }

  Future<void> _onSetRequested(
    TemperatureUnitSetRequested event,
    Emitter<TemperatureUnitState> emit,
  ) async {
    if (state.isLoading || state.unit == event.unit) return;

    try {
      await _setTemperatureUnit.execute(event.unit);
      emit(state.copyWith(unit: event.unit, clearError: true));
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }
}
