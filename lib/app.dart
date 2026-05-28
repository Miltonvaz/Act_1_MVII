import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:actividad_1/injection_container.dart';
import 'package:actividad_1/core/theme/theme.dart';
import 'package:actividad_1/core/theme/util.dart';
import 'package:actividad_1/core/navigation/app_routes.dart';
import 'package:actividad_1/features/user/presentation/providers/user_provider.dart';
import 'package:actividad_1/features/cars/presentation/providers/car_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final di = InjectionContainer();

    final textTheme = createTextTheme(context, "Montserrat", "Roboto");
    final theme = MaterialTheme(textTheme);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider(
            getUsersUseCase: di.getUsersUseCase,
            loginUseCase: di.loginUseCase,
            createUserUseCase: di.createUserUseCase,
            updateUserUseCase: di.updateUserUseCase,
            deleteUserUseCase: di.deleteUserUseCase,
            apiClient: di.apiClient,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => CarProvider(
            getCarsUseCase: di.getCarsUseCase,
            createCarUseCase: di.createCarUseCase,
            updateCarUseCase: di.updateCarUseCase,
            deleteCarUseCase: di.deleteCarUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Consecionaria App',
        theme: theme.light(),
        darkTheme: theme.dark(),
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.home,
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}