import 'package:flutter/material.dart';
import '../../features/user/presentation/pages/login_page.dart';
import '../../features/user/presentation/pages/register_page.dart';
import '../../features/cars/presentation/pages/car_page.dart';
import '../../features/cars/presentation/pages/car_form_page.dart';
import '../../features/cars/domain/entities/car_entity.dart';

class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String users = '/users';
  static const String cars = '/cars';
  static const String carForm = '/car-form';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case cars:
        return MaterialPageRoute(builder: (_) => const CarPage());
      case carForm:
        final car = settings.arguments as CarEntity?;
        return MaterialPageRoute(builder: (_) => CarFormPage(car: car));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No se encontró la ruta: ${settings.name}')),
          ),
        );
    }
  }
}