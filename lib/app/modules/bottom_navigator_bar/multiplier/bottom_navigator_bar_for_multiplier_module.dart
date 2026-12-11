import 'package:provider/provider.dart';

import '../../../core/modules/sisteminha_app_module.dart';
import '../../home/home_controller.dart';
import '../../manage_producers_production/manage_producers_production_controller.dart';
import '../../manage_production/manage_production_controller.dart';
import '../../producer_management/producer_management_controller.dart';
import 'bottom_navigator_bar_for_multiplier_page.dart';

class BottomNavigatorBarForMultiplierModule extends SisteminhaAppModule {
  BottomNavigatorBarForMultiplierModule()
      : super(
          bindings: [
            ChangeNotifierProvider(
              create: (context) => HomeController(
                sisteminhaService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
            ChangeNotifierProvider(
              create: (context) => ManageProductionController(
                sisteminhaService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
            ChangeNotifierProvider(
              create: (context) => ProducerManagementController(
                multiplierService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
            ChangeNotifierProvider(
              create: (context) => ManageProducersProductionController(
                sisteminhaService: context.read(),
                multiplierService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
          ],
          routes: {
            '/bottom_navigator_bar_for_multiplier': (context) =>
                const BottomNavigatorBarForMultiplierPage(),
          },
        );
}
