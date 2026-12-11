import 'package:flutter/material.dart';

import 'colors_app.dart';

class TextStyles {
  static TextStyles? _instance;

  TextStyles._();

  static TextStyles get i {
    _instance ??= TextStyles._();
    return _instance!;
  }

  String get font => 'open_sans';

  TextStyle get textLight => TextStyle(
        fontWeight: FontWeight.w300,
        fontFamily: font,
      );

  TextStyle get textRegular => TextStyle(
        fontWeight: FontWeight.normal,
        fontFamily: font,
      );

  TextStyle get textMedium => TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: font,
      );

  TextStyle get textSemiBold => TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: font,
      );

  TextStyle get textBold => TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: font,
      );

  TextStyle get textExtraBold => TextStyle(
        fontWeight: FontWeight.w800,
        fontFamily: font,
      );

  TextStyle get textButtonLabel => textBold.copyWith(fontSize: 16);

  TextStyle get textTitle => textBold.copyWith(
        fontSize: 36,
        color: Colors.black,
      );

  TextStyle get textSubtitle => textSemiBold.copyWith(
        fontSize: 18,
        color: ColorsApp.i.gray500,
      );

  TextStyle get textLabelFormFieldStyle => textSemiBold.copyWith(
        fontSize: 16,
        color: ColorsApp.i.gray700,
      );

  TextStyle get textStyleLoginPage => textRegular.copyWith(
        color: ColorsApp.i.blue300,
        fontSize: 16,
      );

  TextStyle get textStyleModules => textMedium.copyWith(
        fontSize: 16,
        color: ColorsApp.i.gray800,
      );

  TextStyle get textStyleModulesHomeCard => textBold.copyWith(
        fontSize: 14,
        color: ColorsApp.i.primary,
      );

  TextStyle get textStyleModulesHomeTitleCard => textSemiBold.copyWith(
        fontSize: 12,
        color: ColorsApp.i.gray900,
      );

  TextStyle get textStyleModuleHomeCardTile => textRegular.copyWith(
        fontSize: 12,
        color: ColorsApp.i.gray900,
      );
}

extension TextStylesExtensions on BuildContext {
  TextStyles get textStyles => TextStyles.i;
}
