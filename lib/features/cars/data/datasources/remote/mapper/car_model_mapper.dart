import 'package:actividad_1/features/cars/domain/entities/car_entity.dart';
import 'package:actividad_1/features/cars/data/models/car_model.dart';

extension CarModelMapper on CarModel {
  CarEntity toDomain() {
    return CarEntity(
      id: id,
      make: make,
      model: model,
      year: year,
      mileage: mileage,
      fuelType: fuelType,
      imageUrl: imageUrl,
      price: price,
      status: status,
      color: color,
    );
  }
}

extension CarEntityMapper on CarEntity {
  CarModel toModel() {
    return CarModel(
      id: id,
      make: make,
      model: model,
      year: year,
      mileage: mileage,
      fuelType: fuelType,
      imageUrl: imageUrl,
      price: price,
      status: status,
      color: color,
    );
  }
}