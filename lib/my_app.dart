import 'package:anti_radar/features/map/presentation/screens/map_screen.dart';
import 'package:flutter/material.dart';

import 'features/home/presentation/screens/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MapScreen());
  }
}
