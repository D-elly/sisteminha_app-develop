import 'package:provider/provider.dart';

import '../../core/modules/sisteminha_app_module.dart';
import 'add_production_producer_page.dart';
import 'manage_producers_production_controller.dart';

class ManageProducersProductionModule extends SisteminhaAppModule {
  ManageProducersProductionModule()
      : super(
          bindings: [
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
            '/manage_producers_production/add': (context) =>
                const AddProductionProducerPage(),
          },
        );
}
