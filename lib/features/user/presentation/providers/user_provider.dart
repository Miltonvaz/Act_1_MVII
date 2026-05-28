import 'package:flutter/material.dart';
import '../../../../core/network/consecionaria_api.dart';
import '../../domain/entities/client_entity.dart';
import '../../domain/usecases/get_users_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/create_user_usecase.dart';
import '../../domain/usecases/update_user_usecase.dart';
import '../../domain/usecases/delete_user_usecase.dart';
import 'user_ui_state.dart';

class UserProvider extends ChangeNotifier {
  final GetUsersUseCase _getUsersUseCase;
  final LoginUseCase _loginUseCase;
  final CreateUserUseCase _createUserUseCase;
  final UpdateUserUseCase _updateUserUseCase;
  final DeleteUserUseCase _deleteUserUseCase;
  final ConsecionariaApi _apiClient;

  UserProvider({
    required GetUsersUseCase getUsersUseCase,
    required LoginUseCase loginUseCase,
    required CreateUserUseCase createUserUseCase,
    required UpdateUserUseCase updateUserUseCase,
    required DeleteUserUseCase deleteUserUseCase,
    required ConsecionariaApi apiClient,
  })  : _getUsersUseCase = getUsersUseCase,
        _loginUseCase = loginUseCase,
        _createUserUseCase = createUserUseCase,
        _updateUserUseCase = updateUserUseCase,
        _deleteUserUseCase = deleteUserUseCase,
        _apiClient = apiClient;

  UserUiState _uiState = UserUiState();
  UserUiState get uiState => _uiState;

  void _updateState(UserUiState newState) {
    _uiState = newState;
    notifyListeners();
  }

  Future<void> fetchUsers() async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      final users = await _getUsersUseCase.execute();
      _updateState(_uiState.copyWith(isLoading: false, users: users));
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<bool> login(String email, String password) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      final user = await _loginUseCase.execute(email, password);

      print('🔑 Login exitoso. Token recibido: ${user.token}');

      if (user.token != null) {
        _apiClient.setToken(user.token);
      } else {
        print('⚠️ ADVERTENCIA: El token viene nulo desde la API');
      }

      _updateState(_uiState.copyWith(isLoading: false, currentUser: user));
      return true;
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  Future<void> createUser(ClientEntity user) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _createUserUseCase.execute(user);
      await fetchUsers();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> updateUser(ClientEntity user) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _updateUserUseCase.execute(user);
      await fetchUsers();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> deleteUser(int id) async {
    _updateState(_uiState.copyWith(isLoading: true, errorMessage: null));
    try {
      await _deleteUserUseCase.execute(id);
      await fetchUsers();
    } catch (e) {
      _updateState(_uiState.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void logout() {
    _apiClient.setToken(null);
    _updateState(UserUiState());
  }
}