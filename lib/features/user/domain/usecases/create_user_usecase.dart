import '../entities/client_entity.dart';
import '../repositories/user_repository.dart';

class CreateUserUseCase {
  final UserRepository _repository;
  CreateUserUseCase(this._repository);

  Future<void> execute(ClientEntity user) async {
    return await _repository.createUser(user);
  }
}