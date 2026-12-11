import 'package:flutter/material.dart';

class SisteminhaAppNavigator {
  SisteminhaAppNavigator._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static NavigatorState get to => navigatorKey.currentState!;
}
