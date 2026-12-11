import 'package:flutter/material.dart';

import '../styles/app_styles.dart';
import '../styles/colors_app.dart';
import '../styles/text_styles.dart';

class ThemeConfig {
  ThemeConfig._();

  static final _defaultInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(
      color: ColorsApp.i.gray200,
    ),
  );

  static final _defaultInputTextStyles = TextStyles.i.textRegular.copyWith(
    fontSize: 14,
    color: ColorsApp.i.gray500,
  );

  static final theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: ColorsApp.i.green50,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsApp.i.green200,
      elevation: 1,
      shadowColor: ColorsApp.i.green100,
      toolbarHeight: 80,
    ),
    primaryColor: ColorsApp.i.primary,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorsApp.i.primary,
      primary: ColorsApp.i.primary,
      secondary: ColorsApp.i.secondary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: AppStyles.i.primaryButton,
    ),
    textButtonTheme: TextButtonThemeData(
      style: AppStyles.i.textButtonStyle,
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.white,
      filled: true,
      contentPadding: const EdgeInsets.all(16),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      border: _defaultInputBorder,
      enabledBorder: _defaultInputBorder,
      focusedBorder: _defaultInputBorder,
      errorBorder: _defaultInputBorder.copyWith(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
      ),
      labelStyle: _defaultInputTextStyles,
      hintStyle: _defaultInputTextStyles,
    ),
  );
}
