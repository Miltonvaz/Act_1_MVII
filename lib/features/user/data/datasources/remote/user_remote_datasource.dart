import 'dart:convert';
import 'package:actividad_1/core/network/consecionaria_api.dart';
import 'package:actividad_1/features/user/data/models/client_model.dart';

abstract class UserRemoteDataSource {
  Future<List<ClientModel>> getUsers();
  Future<ClientModel> getUserById(int id);
  Future<ClientModel> login(String email, String password);
  Future<void> createUser(ClientModel user);
  Future<void> updateUser(ClientModel user);
  Future<void> deleteUser(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ConsecionariaApi apiClient;

  UserRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ClientModel>> getUsers() async {
    final response = await apiClient.get('/clients');
    if (response.statusCode == 200) {
      final List jsonResponse = json.decode(response.body);
      return jsonResponse.map((user) => ClientModel.fromJson(user)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  @override
  Future<ClientModel> login(String email, String password) async {
    final response = await apiClient.post(
      '/login',
      json.encode({'email': email, 'password': password}),
    );

    print('📡 API Login Response Status: ${response.statusCode}');
    print('📡 API Login Response Body: ${response.body}');

    if (response.statusCode == 200) {
      return ClientModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Login failed');
    }
  }

  @override
  Future<void> createUser(ClientModel user) async {
    final response = await apiClient.post(
      '/clients',
      json.encode(user.toJson()),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to create user (status: ${response.statusCode}): ${response.body}');
    }
  }

  @override
  Future<void> updateUser(ClientModel user) async {
    final response = await apiClient.put(
      '/clients/${user.id}',
      json.encode(user.toJson()),
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to update user (status: ${response.statusCode}): ${response.body}');
    }
  }

  @override
  Future<ClientModel> getUserById(int id) async {
    final response = await apiClient.get('/clients/$id');
    if (response.statusCode == 200) {
      return ClientModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user');
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    final response = await apiClient.delete('/clients/$id');
    if (response.statusCode != 200) {
      throw Exception('Failed to delete user');
    }
  }
}