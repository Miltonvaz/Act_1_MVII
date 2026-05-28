import 'package:flutter/material.dart';
import '../../domain/entities/car_entity.dart';
import '../../domain/usecases/get_cars_usecase.dart';
import '../../domain/usecases/create_car_usecase.dart';
import '../../domain/usecases/update_car_usecase.dart';
import '../../domain/usecases/delete_car_usecase.dart';
import 'car_ui_state.dart';

class CarProvider extends ChangeNotifier {
  final GetCarsUseCase _getCarsUseCase;
  final CreateCarUseCase _createCarUseCase;
  final UpdateCarUseCase _updateCarUseCase;
  final DeleteCarUseCase _deleteCarUseCase;

  CarProvider({
    required GetCarsUseCase getCarsUseCase,
    required CreateCarUseCase createCarUseCase,
    required UpdateCarUseCase updateCarUseCase,
    required DeleteCarUseCase deleteCarUseCase,
  })  : _getCarsUseCase = getCarsUseCase,
        _createCarUseCase = createCarUseCase,
        _updateCarUseCase = updateCarUseCase,
        _deleteCarUseCase = deleteCarUseCase;

  CarUiState _uiState = CarUiState();
  CarUiState get uiState => _uiState;

  void _updateState(CarUiState newState) {
    _uiState = newState;
    notifyListeners();
  }

  Future<void> fetchCars() async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      final cars = await _getCarsUseCase.execute();
      _updateState(_uiState.copyWith(isLoading: false, cars: cars));
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> createCar(CarEntity car) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _createCarUseCase.execute(car);
      await fetchCars();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> updateCar(CarEntity car) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _updateCarUseCase.execute(car);
      await fetchCars();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> deleteCar(int id) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _deleteCarUseCase.execute(id);
      await fetchCars();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}