import 'package:flutter/material.dart';
import 'app_colors.dart';
class AppTheme {
  AppTheme._();
  static const String quranFont = 'AmiriQuran';
  static ThemeData get theme => ThemeData(useMaterial3:true, brightness:Brightness.light, colorScheme:ColorScheme.fromSeed(seedColor:AppColors.primary, primary:AppColors.primary), scaffoldBackgroundColor:AppColors.background, appBarTheme:const AppBarTheme(backgroundColor:AppColors.primary,foregroundColor:Colors.white,elevation:0));
  static ThemeData get darkTheme => ThemeData(useMaterial3:true, brightness:Brightness.dark, colorScheme:ColorScheme.fromSeed(seedColor:AppColors.primary,brightness:Brightness.dark,primary:const Color(0xFFE5BC62)), scaffoldBackgroundColor:const Color(0xFF171914), appBarTheme:const AppBarTheme(backgroundColor:Color(0xFF25271F),foregroundColor:Color(0xFFF6E8C8),elevation:0), cardColor:const Color(0xFF292B23));
}
