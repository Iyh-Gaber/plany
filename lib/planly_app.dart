import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:planly/Feature/intro/splash.dart';

class PlanlyApp extends StatelessWidget {
  const PlanlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashView(),
    );
  }
}