import 'package:actividad_1/features/user/domain/entities/client_entity.dart';
import 'package:actividad_1/features/user/domain/repositories/user_repository.dart';
import 'package:actividad_1/features/user/data/datasources/remote/user_remote_datasource.dart';
import 'package:actividad_1/features/user/data/datasources/remote/mapper/client_model_mapper.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ClientEntity>> getUsers() async {
    final models = await remoteDataSource.getUsers();
    return models.map((model) => model.toDomain()).toList();
  }

  @override
  Future<ClientEntity> getUserById(int id) async {
    final model = await remoteDataSource.getUserById(id);
    return model.toDomain();
  }

  @override
  Future<ClientEntity> login(String email, String password) async {
    final model = await remoteDataSource.login(email, password);
    return model.toDomain();
  }

  @override
  Future<void> createUser(ClientEntity user) async {
    return await remoteDataSource.createUser(user.toModel());
  }

  @override
  Future<void> updateUser(ClientEntity user) async {
    return await remoteDataSource.updateUser(user.toModel());
  }

  @override
  Future<void> deleteUser(int id) async {
    return await remoteDataSource.deleteUser(id);
  }
}