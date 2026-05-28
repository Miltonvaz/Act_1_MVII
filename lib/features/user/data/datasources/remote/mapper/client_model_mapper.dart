import 'package:actividad_1/features/user/domain/entities/client_entity.dart';
import 'package:actividad_1/features/user/data/models/client_model.dart';

extension ClientModelMapper on ClientModel {
  ClientEntity toDomain() {
    return ClientEntity(
      id: id,
      name: name,
      lastName: lastName,
      password: password,
      email: email,
      cellphone: cellphone,
      age: age,
      token: token,
    );
  }
}

extension ClientEntityMapper on ClientEntity {
  ClientModel toModel({String? token}) {
    return ClientModel(
      id: id,
      name: name,
      lastName: lastName,
      password: password,
      email: email,
      cellphone: cellphone,
      age: age,
      token: token ?? this.token,
    );
  }
}