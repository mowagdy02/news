import 'package:flutter/material.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styles.dart';

class AppTheme {

  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.whiteColor,
    splashColor: AppColors.blackColor,
    primaryColor: AppColors.white50OpacityColor,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
        color: Colors.black,
      ),
    ),
    textTheme: TextTheme(

      // 26 medium
      headlineLarge: AppStyles.medium26black,

      // 24 bold
      headlineMedium: AppStyles.bold24black,

      // 24 medium
      headlineSmall: AppStyles.medium24black,

      // 20 bold
      titleLarge: AppStyles.bold20white.copyWith(
        color: AppColors.blackColor,
      ),

      // 20 medium
      titleMedium: AppStyles.medium20black,

      // 16 bold
      bodyLarge: AppStyles.bold16black,

      // 16 medium
      bodyMedium: AppStyles.medium16black,

      // 14 medium
      bodySmall: AppStyles.medium14black,

      // 12 gray
      labelSmall: AppStyles.medium12gray,
      labelLarge: AppStyles.medium20white,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.blackColor,
    splashColor: AppColors.whiteColor,
    primaryColor: AppColors.blackColor,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
        color: Colors.white,
      ),
    ),
    textTheme: TextTheme(

      // 26 medium
      headlineLarge: AppStyles.medium26white,

      // 24 bold
      headlineMedium: AppStyles.medium24white.copyWith(
        fontWeight: FontWeight.w700,
      ),

      // 24 medium
      headlineSmall: AppStyles.medium24white,

      // 20 bold
      titleLarge: AppStyles.bold20white,

      // 20 medium
      titleMedium: AppStyles.medium20white,

      // 16 bold
      bodyLarge: AppStyles.bold16white,

      // 16 medium
      bodyMedium: AppStyles.medium16white,

      // 14 medium
      bodySmall: AppStyles.medium14white,
      labelLarge: AppStyles.medium20black,

      // 12 gray (same for both)
      labelSmall: AppStyles.medium12gray,
    ),
  );
}