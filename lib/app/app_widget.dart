import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/navigator/sisteminha_app_navigator.dart';
import 'core/ui/theme/theme_config.dart';
import 'modules/auth/auth_module.dart';
import 'modules/bottom_navigator_bar/producer/bottom_navigator_bar_for_producer_module.dart';
import 'modules/bottom_navigator_bar/multiplier/bottom_navigator_bar_for_multiplier_module.dart';
import 'modules/home/home_module.dart';
import 'modules/manage_producers_production/manage_producers_production_module.dart';
import 'modules/manage_production/manage_production_module.dart';
import 'modules/producer_management/producer_management_module.dart';
import 'modules/splash/splash_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sisteminha App',
      theme: ThemeConfig.theme,
      navigatorKey: SisteminhaAppNavigator.navigatorKey,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('pt', 'BR'),
      ],
      builder: (context, child) {
        return SafeArea(
          top: false,
          bottom: true,
          child: child!,
        );
      },
      routes: {
        '/': (_) => const SplashPage(),
        ...AuthModule().routers,
        ...BottomNavigatorBarForMultiplierModule().routers,
        ...BottomNavigatorBarForProducerModule().routers,
        ...HomeModule().routers,
        ...ManageProductionModule().routers,
        ...ProducerManagementModule().routers,
        ...ManageProducersProductionModule().routers,
      },
    );
  }
}
