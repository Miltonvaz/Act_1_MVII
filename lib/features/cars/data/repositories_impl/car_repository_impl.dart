import 'package:actividad_1/features/cars/domain/entities/car_entity.dart';
import 'package:actividad_1/features/cars/domain/repositories/car_repository.dart';
import 'package:actividad_1/features/cars/data/datasources/remote/car_remote_datasource.dart';
import 'package:actividad_1/features/cars/data/datasources/remote/mapper/car_model_mapper.dart';

class CarRepositoryImpl implements CarRepository {
  final CarRemoteDataSource remoteDataSource;

  CarRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CarEntity>> getCars() async {
    final models = await remoteDataSource.getCars();
    return models.map((model) => model.toDomain()).toList();
  }

  @override
  Future<void> createCar(CarEntity car) async {
    return await remoteDataSource.createCar(car.toModel());
  }

  @override
  Future<void> updateCar(CarEntity car) async {
    return await remoteDataSource.updateCar(car.toModel());
  }

  @override
  Future<void> deleteCar(int id) async {
    return await remoteDataSource.deleteCar(id);
  }
}