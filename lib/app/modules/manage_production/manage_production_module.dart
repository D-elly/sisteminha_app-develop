import 'package:provider/provider.dart';

import '../../core/modules/sisteminha_app_module.dart';
import 'add_production_page.dart';
import 'manage_production_controller.dart';

class ManageProductionModule extends SisteminhaAppModule {
  ManageProductionModule()
      : super(
          bindings: [
            ChangeNotifierProvider(
              create: (context) => ManageProductionController(
                sisteminhaService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
          ],
          routes: {
            '/manage_production/add': (context) => const AddProductionPage(),
          },
        );
}
