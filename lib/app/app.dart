import 'package:auto_wear_app/modules/splash/view/splash_view.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SplashView(), debugShowCheckedModeBanner: false);
  }
}
