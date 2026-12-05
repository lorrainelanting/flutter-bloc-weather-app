part of 'default_location_bloc.dart';

class DefaultLocationState extends Equatable {
  final DefaultLocation? location;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;

  const DefaultLocationState({
    this.location,
    this.isLoading = true,
    this.isSaving = false,
    this.errorMessage,
  });

  DefaultLocationState copyWith({
    DefaultLocation? location,
    bool clearLocation = false,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DefaultLocationState(
      location: clearLocation ? null : location ?? this.location,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [location, isLoading, isSaving, errorMessage];
}
