import '../repositories/user_repository.dart';

class DeleteUserUseCase {
  final UserRepository _repository;
  DeleteUserUseCase(this._repository);

  Future<void> execute(int id) async {
    return await _repository.deleteUser(id);
  }
}