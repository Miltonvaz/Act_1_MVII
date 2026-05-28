import 'dart:convert';
import 'package:actividad_1/core/network/consecionaria_api.dart';
import '../../models/car_model.dart';

abstract class CarRemoteDataSource {
  Future<List<CarModel>> getCars();
  Future<void> createCar(CarModel car);
  Future<void> updateCar(CarModel car);
  Future<void> deleteCar(int id);
}

class CarRemoteDataSourceImpl implements CarRemoteDataSource {
  final ConsecionariaApi apiClient;

  CarRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<CarModel>> getCars() async {
    final response = await apiClient.get('/cars');
    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedData = json.decode(response.body);

      final List jsonList = decodedData['cars'] ?? [];
      return jsonList.map((car) => CarModel.fromJson(car)).toList();
    } else {
      throw Exception('Failed to load cars from API');
    }
  }

  @override
  Future<void> createCar(CarModel car) async {
    final body = json.encode(car.toJson());
    print('📦 ENVIANDO A API (POST /cars): $body');

    final response = await apiClient.post('/cars', body);

    print('📡 RESPUESTA API (POST /cars): [${response.statusCode}] ${response.body}');

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to create car: ${response.body}');
    }
  }

  @override
  Future<void> updateCar(CarModel car) async {
    final body = json.encode(car.toJson());
    print('📦 ENVIANDO A API (PUT /cars/${car.id}): $body');

    final response = await apiClient.put('/cars/${car.id}', body);

    print('📡 RESPUESTA API (PUT /cars/${car.id}): [${response.statusCode}] ${response.body}');

    if (response.statusCode != 200) {
      throw Exception('Failed to update car: ${response.body}');
    }
  }

  @override
  Future<void> deleteCar(int id) async {
    final response = await apiClient.delete('/cars/$id');
    if (response.statusCode != 200) {
      throw Exception('Failed to delete car');
    }
  }
}