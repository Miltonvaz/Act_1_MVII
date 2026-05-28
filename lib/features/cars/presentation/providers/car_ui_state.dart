import '../../domain/entities/car_entity.dart';

class CarUiState {
  final bool isLoading;
  final List<CarEntity> cars;
  final String? errorMessage;

  CarUiState({
    this.isLoading = false,
    this.cars = const [],
    this.errorMessage,
  });

  CarUiState copyWith({
    bool? isLoading,
    List<CarEntity>? cars,
    String? errorMessage,
  }) {
    return CarUiState(
      isLoading: isLoading ?? this.isLoading,
      cars: cars ?? this.cars,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}