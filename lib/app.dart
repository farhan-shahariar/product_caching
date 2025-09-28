import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_caching/presentation/ui/screens/home_screen.dart';

import 'controller_binder.dart';



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: ControllerBinder(),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
