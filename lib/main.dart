import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:actividad_1/app.dart';

import 'injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  InjectionContainer().init();

  runApp(
    DevicePreview(
      enabled: kIsWeb,
      builder: (context) => const MyApp(),
    ),
  );
}