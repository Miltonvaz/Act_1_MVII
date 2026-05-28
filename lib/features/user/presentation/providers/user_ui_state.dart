import '../../domain/entities/client_entity.dart';

class UserUiState {
  final bool isLoading;
  final List<ClientEntity> users;
  final String? errorMessage;
  final ClientEntity? currentUser;

  UserUiState({
    this.isLoading = false,
    this.users = const [],
    this.errorMessage,
    this.currentUser,
  });

  UserUiState copyWith({
    bool? isLoading,
    List<ClientEntity>? users,
    String? errorMessage,
    ClientEntity? currentUser,
  }) {
    return UserUiState(
      isLoading: isLoading ?? this.isLoading,
      users: users ?? this.users,
      errorMessage: errorMessage ?? this.errorMessage,
      currentUser: currentUser ?? this.currentUser,
    );
  }
}