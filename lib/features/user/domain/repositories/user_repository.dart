import '../entities/client_entity.dart';

abstract class UserRepository {
  Future<List<ClientEntity>> getUsers();
  Future<ClientEntity> getUserById(int id);
  Future<ClientEntity> login(String email, String password);
  Future<void> createUser(ClientEntity user);
  Future<void> updateUser(ClientEntity user);
  Future<void> deleteUser(int id);
}