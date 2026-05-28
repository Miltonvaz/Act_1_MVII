import '../repositories/car_repository.dart';

class DeleteCarUseCase {
  final CarRepository repository;
  DeleteCarUseCase(this.repository);
  Future<void> execute(int id) => repository.deleteCar(id);
}