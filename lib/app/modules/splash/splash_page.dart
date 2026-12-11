import 'package:flutter/material.dart';

import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/widgets/sisteminha_app_button.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: context.screenWidth,
                height: context.percentHeight(0.36),
              ),
              const SizedBox(
                height: 64,
              ),
              SisteminhaAppButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/login');
                },
                label: 'Entrar',
                width: context.screenWidth,
                borderSide: BorderSide(
                  color: ColorsApp.i.green400,
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              SisteminhaAppButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/register/page1');
                },
                label: 'Criar conta',
                backgroundColor: ColorsApp.i.secondary,
                width: context.screenWidth,
                borderSide: BorderSide(
                  color: ColorsApp.i.blue400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
