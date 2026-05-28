import '../entities/client_entity.dart';
import '../repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository repository;

  GetUsersUseCase(this.repository);

  Future<List<ClientEntity>> execute() {
    return repository.getUsers();
  }
}