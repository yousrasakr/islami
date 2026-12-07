import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/Home_screen/home_screen.dart';
import 'package:islami_app/Intro_Screen/intro_screen.dart';
import 'package:islami_app/Sura_Details_Screen/sura_details_screen.dart';
import 'package:islami_app/core/AppColors/Routes/routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.introRouteName,
      routes: {
        Routes.introRouteName: (context) => IslamiIntroScreen(),
        Routes.homeRouteName: (context) => HomeScreen(),
        Routes.SuraDetailsRouteName: (context) => SuraDetailsScreen(),
      },
    );
  }
}
