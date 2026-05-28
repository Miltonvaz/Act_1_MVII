import 'package:http/http.dart' as http;
import 'package:actividad_1/core/network/consecionaria_api.dart';

import 'package:actividad_1/features/user/data/datasources/remote/user_remote_datasource.dart';
import 'package:actividad_1/features/user/data/repositories_impl/user_repository_impl.dart';
import 'package:actividad_1/features/user/domain/usecases/get_users_usecase.dart';
import 'package:actividad_1/features/user/domain/usecases/login_usecase.dart';
import 'package:actividad_1/features/user/domain/usecases/create_user_usecase.dart';
import 'package:actividad_1/features/user/domain/usecases/update_user_usecase.dart';
import 'package:actividad_1/features/user/domain/usecases/delete_user_usecase.dart';

import 'package:actividad_1/features/cars/data/datasources/remote/car_remote_datasource.dart';
import 'package:actividad_1/features/cars/data/repositories_impl/car_repository_impl.dart';
import 'package:actividad_1/features/cars/domain/usecases/get_cars_usecase.dart';
import 'package:actividad_1/features/cars/domain/usecases/create_car_usecase.dart';
import 'package:actividad_1/features/cars/domain/usecases/update_car_usecase.dart';
import 'package:actividad_1/features/cars/domain/usecases/delete_car_usecase.dart';

class InjectionContainer {
  static final InjectionContainer _instance = InjectionContainer._internal();
  factory InjectionContainer() => _instance;
  InjectionContainer._internal();

  late final ConsecionariaApi apiClient;

  late final GetUsersUseCase getUsersUseCase;
  late final LoginUseCase loginUseCase;
  late final CreateUserUseCase createUserUseCase;
  late final UpdateUserUseCase updateUserUseCase;
  late final DeleteUserUseCase deleteUserUseCase;
  late final GetCarsUseCase getCarsUseCase;
  late final CreateCarUseCase createCarUseCase;
  late final UpdateCarUseCase updateCarUseCase;
  late final DeleteCarUseCase deleteCarUseCase;

  void init() {
    final httpClient = http.Client();
    apiClient = ConsecionariaApi(client: httpClient, baseUrl: 'https://deluxo.tilines.shop');
    final userRepository = UserRepositoryImpl(
      remoteDataSource: UserRemoteDataSourceImpl(apiClient: apiClient),
    );
    final carRepository = CarRepositoryImpl(
      remoteDataSource: CarRemoteDataSourceImpl(apiClient: apiClient),
    );
    getUsersUseCase = GetUsersUseCase(userRepository);
    loginUseCase = LoginUseCase(userRepository);
    createUserUseCase = CreateUserUseCase(userRepository);
    updateUserUseCase = UpdateUserUseCase(userRepository);
    deleteUserUseCase = DeleteUserUseCase(userRepository);
    getCarsUseCase = GetCarsUseCase(carRepository);
    createCarUseCase = CreateCarUseCase(carRepository);
    updateCarUseCase = UpdateCarUseCase(carRepository);
    deleteCarUseCase = DeleteCarUseCase(carRepository);
  }
}