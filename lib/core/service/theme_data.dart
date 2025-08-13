import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors().backgroundColorLight,
      elevation: 0,
    ),
    primaryColor: AppColors().primaryColorLight,
    scaffoldBackgroundColor: AppColors().backgroundColorLight,
    textTheme: TextTheme(bodyLarge: TextStyle(color: AppColors().blackColor)),
  );
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors().backgroundColorDark,
    appBarTheme: AppBarTheme(
      color: AppColors().backgroundColorDark,
      iconTheme: IconThemeData(color: AppColors().whiteColor),
    ),
    primaryColor: AppColors().primaryColorDark,
    textTheme: TextTheme(bodyLarge: TextStyle(color: AppColors().whiteColor)),
  );
}
