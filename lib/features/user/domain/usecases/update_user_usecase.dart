import '../entities/client_entity.dart';
import '../repositories/user_repository.dart';

class UpdateUserUseCase {
  final UserRepository _repository;
  UpdateUserUseCase(this._repository);

  Future<void> execute(ClientEntity user) async {
    return await _repository.updateUser(user);
  }
}