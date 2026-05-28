import '../entities/client_entity.dart';
import '../repositories/user_repository.dart';

class LoginUseCase {
  final UserRepository _repository;

  LoginUseCase(this._repository);

  Future<ClientEntity> execute(String email, String password) {
    return _repository.login(email, password);
  }
}