import 'package:flutter/material.dart';

import 'colors_app.dart';
import 'text_styles.dart';

class AppStyles {
  static AppStyles? _instance;

  AppStyles._();

  static AppStyles get i {
    _instance ??= AppStyles._();
    return _instance!;
  }

  ButtonStyle get primaryButton => ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: ColorsApp.i.primary,
        foregroundColor: ColorsApp.i.gray50,
        textStyle: TextStyles.i.textButtonLabel,
      );

  ButtonStyle get textButtonStyle => TextButton.styleFrom(
        overlayColor: Colors.transparent,
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 0),
      );
}

extension AppStylesExtensions on BuildContext {
  AppStyles get appStyles => AppStyles.i;
}
