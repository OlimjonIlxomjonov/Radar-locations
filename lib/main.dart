import 'package:anti_radar/my_bloc_provider.dart';
import 'package:flutter/material.dart';

import 'core/di/service_locator.dart';
import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setup();
  runApp(MyBlocProvider(child: MyApp()));
}
