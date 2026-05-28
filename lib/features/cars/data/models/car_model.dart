import 'package:actividad_1/features/cars/domain/entities/car_entity.dart';

class CarModel extends CarEntity {
  CarModel({
    required super.id,
    required super.make,
    required super.model,
    required super.year,
    required super.mileage,
    required super.fuelType,
    required super.imageUrl,
    required super.price,
    required super.status,
    required super.color,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'] ?? 0,
      make: json['make'] ?? '',
      model: json['model'] ?? '',
      year: json['year'] ?? 0,
      mileage: json['mileage'] ?? 0,
      fuelType: json['fuel_type'] ?? '',
      imageUrl: json['image_url'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'Disponible',
      color: json['color'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'make': make,
      'model': model,
      'year': year,
      'mileage': mileage,
      'fuel_type': fuelType,
      'image_url': imageUrl,
      'price': price,
      'status': status,
      'color': color,
    };
  }

  static CarModel fromEntity(CarEntity entity) {
    return CarModel(
      id: entity.id,
      make: entity.make,
      model: entity.model,
      year: entity.year,
      mileage: entity.mileage,
      fuelType: entity.fuelType,
      imageUrl: entity.imageUrl,
      price: entity.price,
      status: entity.status,
      color: entity.color,
    );
  }
}