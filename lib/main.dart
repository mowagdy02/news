import 'package:flutter/material.dart';
import 'package:news/home/%20news/category_fragment/category_fragment.dart';
import 'package:news/home/category_details.dart';
import 'package:news/home/home_screen.dart';
import 'package:news/utils/App_theme.dart';
import 'package:news/utils/app_routes.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme:AppTheme.darkTheme ,
      themeMode: ThemeMode.dark,
    );
  }
}
