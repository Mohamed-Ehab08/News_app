import 'package:flutter/material.dart';
import 'package:news/utils/App_colors.dart';
import 'package:news/utils/App_styles.dart';

class AppTheme {


  static final  ThemeData LightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.WhiteColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.WhiteColor,
      iconTheme: IconThemeData(
        color: AppColors.BlackColor
      ),
    ),
    textTheme: TextTheme(
      displayLarge: AppStyles.black20medium,
      displayMedium: AppStyles.black24medium,
      bodyLarge: AppStyles.black16bold,
      bodyMedium: AppStyles.black14medium,
        bodySmall: AppStyles.white30bold,
      displaySmall: AppStyles.white14medium


    ),
    hintColor: AppColors.BlackColor,
    dividerColor: AppColors.WhiteColor

  );
  static final  ThemeData DarkTheme = ThemeData(
      scaffoldBackgroundColor: AppColors.BlackColor,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.BlackColor,
        iconTheme: IconThemeData(
            color: AppColors.WhiteColor
        ),
      ),
    textTheme: TextTheme(
        displayLarge: AppStyles.white20medium,
        displayMedium: AppStyles.white24medium,
        bodyLarge: AppStyles.white16bold,
        bodyMedium: AppStyles.white14medium,
        bodySmall: AppStyles.black30bold,
      displaySmall: AppStyles.black14medium
  ),
    hintColor: AppColors.WhiteColor,
    dividerColor: AppColors.BlackColor
  );
}