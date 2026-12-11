import 'package:provider/provider.dart';

import '../../core/modules/sisteminha_app_module.dart';
import 'add_producer_page.dart';
import 'location_detail_producer/location_detail_producer_page.dart';
import 'producer_management_controller.dart';

class ProducerManagementModule extends SisteminhaAppModule {
  ProducerManagementModule()
      : super(
          bindings: [
            ChangeNotifierProvider(
              create: (context) => ProducerManagementController(
                firebaseAuth: context.read(),
                multiplierService: context.read(),
                logger: context.read(),
              ),
            ),
          ],
          routes: {
            '/producer_management/add': (context) => const AddProducerPage(),
            '/location_detail_producer': (context) =>
                const LocationDetailProducerPage(),
          },
        );
}
