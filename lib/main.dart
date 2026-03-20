import 'package:crafty/screens/DashboardScreen.dart';
import 'package:crafty/screens/DetailScreen.dart';
import 'package:crafty/screens/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:crafty/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override

  Widget build(BuildContext context) {
    return ResponsiveSizer(
        builder: (context, orientation, screenType) {
          return MaterialApp(
              title: 'Crazy Furniture',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.themeData,
              home: Splashscreen()
          );
        }
    );
  }

}