import '../entities/car_entity.dart';
import '../repositories/car_repository.dart';

class UpdateCarUseCase {
  final CarRepository repository;
  UpdateCarUseCase(this.repository);
  Future<void> execute(CarEntity car) => repository.updateCar(car);
}