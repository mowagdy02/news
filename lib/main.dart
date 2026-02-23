import 'package:flutter/material.dart';
import 'package:news/home/%20news/category_fragment/category_fragment.dart';
import 'package:news/home/category_details.dart';
import 'package:news/home/home_screen.dart';
import 'package:news/provider/Theme_mode.dart';
import 'package:news/utils/App_theme.dart';
import 'package:news/utils/app_routes.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(MultiProvider(child: MyApp(),providers: [
    ChangeNotifierProvider(create: (context) => AppThemeProvider(),),

  ],));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var appThemeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme:AppTheme.darkTheme ,
      themeMode:appThemeProvider.appTheme,
    );
  }
}
