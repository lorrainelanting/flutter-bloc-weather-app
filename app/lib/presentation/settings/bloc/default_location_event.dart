part of 'default_location_bloc.dart';

abstract class DefaultLocationEvent extends Equatable {
  const DefaultLocationEvent();

  @override
  List<Object?> get props => [];
}

class DefaultLocationLoadRequested extends DefaultLocationEvent {
  const DefaultLocationLoadRequested();
}

class DefaultLocationSetRequested extends DefaultLocationEvent {
  final DefaultLocation? location;

  const DefaultLocationSetRequested(this.location);

  @override
  List<Object?> get props => [location];
}
