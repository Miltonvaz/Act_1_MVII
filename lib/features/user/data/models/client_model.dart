import '../../domain/entities/client_entity.dart';

class ClientModel extends ClientEntity {
  ClientModel({
    required super.id,
    required super.name,
    required super.lastName,
    required super.password,
    required super.email,
    required super.cellphone,
    super.age,
    super.token,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      lastName: json['lastName'] ?? '',
      password: json['password'] ?? '',
      email: json['email'] ?? '',
      cellphone: json['cellphone'] ?? '',
      age: json['age'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'lastName': lastName,
      'password': password,
      'email': email,
      'cellphone': cellphone,
      'age': age,
      'token': token,
    };
  }

  static ClientModel fromEntity(ClientEntity entity) {
    return ClientModel(
      id: entity.id,
      name: entity.name,
      lastName: entity.lastName,
      password: entity.password,
      email: entity.email,
      cellphone: entity.cellphone,
      age: entity.age,
      token: entity.token,
    );
  }
}