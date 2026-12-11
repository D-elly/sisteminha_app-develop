import 'package:provider/provider.dart';

import '../../core/modules/sisteminha_app_module.dart';
import 'form/form_page.dart';
import 'home_controller.dart';
import 'home_modules/add_module_page.dart';
import 'home_modules/home_modules_controller.dart';
import 'home_modules/home_modules_page.dart';
import 'invitation_page.dart';
import 'multiplier_requests_page.dart';

class HomeModule extends SisteminhaAppModule {
  HomeModule()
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
              create: (context) => HomeModulesController(
                sisteminhaService: context.read(),
                firebaseAuth: context.read(),
                logger: context.read(),
              ),
            ),
          ],
          routes: {
            '/home/modules': (context) => HomeModulesPage(),
            '/home/modules/add': (context) => const AddModulePage(),
            '/home/form': (context) => const FormPage(),
            '/home/invitation': (context) => const InvitationPage(),
            '/home/multiplier_requests': (context) =>
                const MultiplierRequestsPage(),
          },
        );
}
