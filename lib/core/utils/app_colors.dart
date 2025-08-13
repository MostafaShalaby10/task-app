import 'package:flutter/material.dart';


mixin class LightThemeColors{
   Color backgroundColorLight = const Color(0xFFF9FAFB);
   Color primaryColorLight = const Color(0xFF1F2937);
   Color blackColor = const Color(0xFF000000);
   Color whiteColor = const Color(0xFFFFFFFF);
   Color errorColor = const Color(0xFFFF6B6B);
   Color successColor = const Color(0xFF2ECC71);
   Color warningColor = const Color(0xFFFFC107);
}
mixin class DarkThemeColors{
   Color backgroundColorDark = const Color(0xFF111827);
   Color primaryColorDark = const Color(0xFFF9FAFB);
   Color blackColor = const Color(0xFF000000);
   Color whiteColor = const Color(0xFFFFFFFF);
   Color errorColor = const Color(0xFFFF6B6B);
   Color successColor = const Color(0xFF2ECC71);
   Color warningColor = const Color(0xFFFFC107);
}

class AppColors with LightThemeColors, DarkThemeColors {
  AppColors._internal(); 
    factory AppColors() => AppColors._internal();


}