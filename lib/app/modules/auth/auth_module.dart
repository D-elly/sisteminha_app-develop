import 'package:provider/provider.dart';

import '../../core/modules/sisteminha_app_module.dart';
import 'login/login_controller.dart';
import 'login/login_page.dart';
import 'register/location_detail/location_detail_page.dart';
import 'register/register_controller.dart';
import 'register/register_page1.dart';
import 'register/register_page2.dart';

class AuthModule extends SisteminhaAppModule {
  AuthModule()
      : super(
          bindings: [
            ChangeNotifierProvider(
              create: (context) => LoginController(
                userService: context.read(),
                logger: context.read(),
              ),
            ),
            ChangeNotifierProvider(
              create: (context) => RegisterController(
                userService: context.read(),
                logger: context.read(),
              ),
            ),
          ],
          routes: {
            '/login': (context) => const LoginPage(),
            '/register/page1': (context) => const RegisterPage1(),
            '/register/page2': (context) => const RegisterPage2(),
            '/location_detail': (context) => const LocationDetailPage(),
          },
        );
}
