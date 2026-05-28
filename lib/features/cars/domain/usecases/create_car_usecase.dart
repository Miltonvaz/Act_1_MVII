import '../entities/car_entity.dart';
import '../repositories/car_repository.dart';

class CreateCarUseCase {
  final CarRepository repository;
  CreateCarUseCase(this.repository);
  Future<void> execute(CarEntity car) => repository.createCar(car);
}