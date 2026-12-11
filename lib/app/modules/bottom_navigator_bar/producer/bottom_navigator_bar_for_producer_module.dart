import 'package:provider/provider.dart';

import '../../../core/modules/sisteminha_app_module.dart';
import '../../home/home_controller.dart';
import '../../manage_production/manage_production_controller.dart';
import 'bottom_navigator_bar_for_producer_page.dart';

class BottomNavigatorBarForProducerModule extends SisteminhaAppModule {
  BottomNavigatorBarForProducerModule()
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
          ],
          routes: {
            '/bottom_navigator_bar_for_producer': (context) =>
                const BottomNavigatorBarForProducerPage(),
          },
        );
}
