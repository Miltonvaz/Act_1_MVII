import '../entities/car_entity.dart';

abstract class CarRepository {
  Future<List<CarEntity>> getCars();
  Future<void> createCar(CarEntity car);
  Future<void> updateCar(CarEntity car);
  Future<void> deleteCar(int id);
}