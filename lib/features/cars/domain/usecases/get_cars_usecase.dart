import '../entities/car_entity.dart';
import '../repositories/car_repository.dart';

class GetCarsUseCase {
  final CarRepository repository;
  GetCarsUseCase(this.repository);
  Future<List<CarEntity>> execute() => repository.getCars();
}