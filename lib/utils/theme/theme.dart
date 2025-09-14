import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../constants/colors.dart';
import 'custom/appbar_theme.dart';
import 'custom/bottom_sheet_theme.dart';
import 'custom/checkbox_theme.dart';
import 'custom/chip_theme.dart';
import 'custom/elevated_button_theme.dart';
import 'custom/outlined_buttom_theme.dart';
import 'custom/text_field_theme.dart';
import 'custom/text_theme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    fontFamily: 'SFProDisplay',
    brightness: Brightness.light,
    primaryColor: ConstantColors.primary,
    scaffoldBackgroundColor: ConstantColors.white,
    textTheme: CustomTextTheme.lightTextTheme,
    chipTheme: CustomChipTheme.lightChipTheme,
    appBarTheme: CustomAppBarTheme.lightAppBarTheme,
    checkboxTheme: CustomCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: CustomBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: CustomElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: CustomOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: CustomTextFormFieldTheme.lightInputDecorationTheme,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: ConstantColors.grey.withValues(alpha: 0.5),
      cursorColor: ConstantColors.dark,
      selectionHandleColor: ConstantColors.white,
    ),
    cupertinoOverrideTheme: CupertinoThemeData(
      primaryColor: ConstantColors.white,
      textTheme: CupertinoTextThemeData(
        textStyle: TextStyle(color: ConstantColors.dark),
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData(
    fontFamily: 'SFProDisplay',
    brightness: Brightness.dark,
    primaryColor: ConstantColors.primary,
    scaffoldBackgroundColor: ConstantColors.black,
    textTheme: CustomTextTheme.darkTextTheme,
    chipTheme: CustomChipTheme.darkChipTheme,
    appBarTheme: CustomAppBarTheme.darkAppBarTheme,
    checkboxTheme: CustomCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: CustomBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: CustomElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: CustomOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: CustomTextFormFieldTheme.darkInputDecorationTheme,
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: ConstantColors.grey.withValues(alpha: 0.5),
      cursorColor: ConstantColors.dark,
      selectionHandleColor: ConstantColors.white,
    ),
    cupertinoOverrideTheme: CupertinoThemeData(
      primaryColor: ConstantColors.black,
      brightness: Brightness.dark,
      textTheme: CupertinoTextThemeData(
        textStyle: TextStyle(color: ConstantColors.white),
      ),
    ),
  );
}
