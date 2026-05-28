class ClientEntity {
  final int id;
  final String name;
  final String lastName;
  final String password;
  final String email;
  final String cellphone;
  final int? age;
  final String? token;

  ClientEntity({
    required this.id,
    required this.name,
    required this.lastName,
    required this.password,
    required this.email,
    required this.cellphone,
    this.age,
    this.token,
  });
}