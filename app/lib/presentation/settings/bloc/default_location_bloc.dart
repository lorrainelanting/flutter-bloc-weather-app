import 'package:core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:location/location.dart';

part 'default_location_event.dart';
part 'default_location_state.dart';

@injectable
class DefaultLocationBloc
    extends Bloc<DefaultLocationEvent, DefaultLocationState> {
  final GetDefaultLocationUseCase _getDefaultLocation;
  final SetDefaultLocationUseCase _setDefaultLocation;

  DefaultLocationBloc(this._getDefaultLocation, this._setDefaultLocation)
    : super(const DefaultLocationState()) {
    on<DefaultLocationLoadRequested>(_onLoadRequested);
    on<DefaultLocationSetRequested>(_onSetRequested);
  }

  String _errorMessage(Object error) =>
      error is Failure ? error.message : error.toString();

  Future<void> _onLoadRequested(
    DefaultLocationLoadRequested event,
    Emitter<DefaultLocationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final location = await _getDefaultLocation.execute();
      emit(
        state.copyWith(
          location: location,
          clearLocation: location == null,
          isLoading: false,
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(isLoading: false, errorMessage: _errorMessage(error)),
      );
    }
  }

  Future<void> _onSetRequested(
    DefaultLocationSetRequested event,
    Emitter<DefaultLocationState> emit,
  ) async {
    if (state.isLoading || state.isSaving) return;

    emit(state.copyWith(isSaving: true, clearError: true));
    try {
      await _setDefaultLocation.execute(event.location);
      emit(
        state.copyWith(
          location: event.location,
          clearLocation: event.location == null,
          isSaving: false,
          clearError: true,
        ),
      );
    } catch (error) {
      emit(state.copyWith(isSaving: false, errorMessage: _errorMessage(error)));
    }
  }
}
