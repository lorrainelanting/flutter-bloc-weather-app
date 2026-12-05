part of 'temperature_unit_bloc.dart';

class TemperatureUnitState extends Equatable {
  final TemperatureUnit unit;
  final bool isLoading;
  final String? errorMessage;

  const TemperatureUnitState({
    this.unit = TemperatureUnit.celsius,
    this.isLoading = true,
    this.errorMessage,
  });

  TemperatureUnitState copyWith({
    TemperatureUnit? unit,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TemperatureUnitState(
      unit: unit ?? this.unit,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [unit, isLoading, errorMessage];
}
