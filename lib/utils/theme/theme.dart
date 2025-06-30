import 'package:flutter/material.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/outlined_button_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/appbar_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/text_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/chip_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:on_time_delivery/utils/theme/custom_themes/text_field_theme.dart';

class OAppTheme {
  OAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Karla',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    textTheme: OTextTheme.lightTextTheme,
    chipTheme: OChipTheme.lightChipTheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: OAppBarTheme.lightAppBarTheme,
    checkboxTheme: OCheckBoxTheme.lightCheckBoxTheme,
    bottomSheetTheme: OBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: OElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: OOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: OTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Karla',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    textTheme: OTextTheme.darkTextTheme,
    chipTheme: OChipTheme.darkChipTheme,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: OAppBarTheme.darkAppBarTheme,
    checkboxTheme: OCheckBoxTheme.darkCheckBoxTheme,
    bottomSheetTheme: OBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: OElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: OOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: OTextFormFieldTheme.darkInputDecorationTheme,
  );
}
