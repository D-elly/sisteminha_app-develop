import 'package:flutter/material.dart';

class ColorsApp {
  static ColorsApp? _instance;

  ColorsApp._();

  static ColorsApp get i {
    _instance ??= ColorsApp._();
    return _instance!;
  }

  Color get primary => _green300;
  Color get secondary => _blue300;

  final Color _green300 = const Color(0xFF00773D);
  final Color _blue300 = const Color(0xFF004994);

  Color get green50 => const Color(0xFFE6F1EC);
  Color get green100 => const Color(0xFFD9EBE2);
  Color get green200 => const Color(0xFFB0D5C3);
  Color get green300 => const Color(0xFF00773D);
  Color get green400 => const Color(0xFF006B37);
  Color get green800 => const Color(0xFF00361B);
  Color get green900 => const Color(0xFF002A15);
  Color get gray50 => const Color(0xFFF9FAFB);
  Color get gray100 => const Color(0xFFF3F4F6);
  Color get gray200 => const Color(0xFFE5E7EB);
  Color get gray300 => const Color(0xFFBFBFBF);
  Color get gray400 => const Color(0xFF9CA3AF);
  Color get gray500 => const Color(0xFF828282);
  Color get gray700 => const Color(0xFF585858);
  Color get gray800 => const Color(0xFF1F2937);
  Color get gray900 => const Color(0xFF111827);
  Color get blue50 => const Color(0xFFE6EDF4);
  Color get blue100 => const Color(0xFFD9E4EF);
  Color get blue200 => const Color(0xFFB0C7DE);
  Color get blue300 => const Color(0xFF004994);
  Color get blue400 => const Color(0xFF004285);
  Color get blue500 => const Color(0xFF003A76);
  Color get red500 => const Color(0xFFD63336);
  Color get red600 => const Color(0xFFCD191E);
}

extension ColorsAppExtensions on BuildContext {
  ColorsApp get colors => ColorsApp.i;
}
