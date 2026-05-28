import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:actividad_1/core/network/consecionaria_api.dart';

void main() {
  test('agrega el token como Authorization Bearer en las peticiones', () async {
    final mockClient = MockClient((request) async {
      expect(request.headers['Authorization'], 'Bearer token-de-prueba');
      return http.Response('ok', 200);
    });

    final api = ConsecionariaApi(client: mockClient, baseUrl: 'https:
    api.setToken('token-de-prueba');

    await api.get('/clientes');
  });
}
