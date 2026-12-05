part of 'temperature_unit_bloc.dart';

abstract class TemperatureUnitEvent extends Equatable {
  const TemperatureUnitEvent();

  @override
  List<Object?> get props => [];
}

class TemperatureUnitLoadRequested extends TemperatureUnitEvent {
  const TemperatureUnitLoadRequested();
}

class TemperatureUnitSetRequested extends TemperatureUnitEvent {
  final TemperatureUnit unit;

  const TemperatureUnitSetRequested(this.unit);

  @override
  List<Object?> get props => [unit];
}
