import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/helpers/loader.dart';
import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import 'home_modules_controller.dart';
import 'widgets/module_card.dart';
import '../../../core/ui/widgets/sisteminha_app_title_page.dart';

class HomeModulesPage extends StatefulWidget {
  const HomeModulesPage({super.key});

  @override
  State<HomeModulesPage> createState() => _HomeModulesPageState();
}

class _HomeModulesPageState extends State<HomeModulesPage> with Loader {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbarBack(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SisteminhaAppTitlePage(
                title: 'Módulos',
                description: 'Adicione, edite e exclua seus módulos',
              ),
              const SizedBox(
                height: 16,
              ),
              Center(
                child: StreamBuilder(
                  stream:
                      context.read<HomeModulesController>().streamGetModules(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        height: context.percentHeight(.65),
                        child: Center(
                          child: AbsorbPointer(
                            child: LoadingAnimationWidget.progressiveDots(
                              color: ColorsApp.i.green200,
                              size: 80,
                            ),
                          ),
                        ),
                      );
                    }

                    if (snapshot.hasError) {
                      return SizedBox(
                        height: context.percentHeight(.65),
                        child: Center(
                          child: Text(
                            'Erro ao carregar os dados',
                            style: TextStyles.i.textBold.copyWith(
                              fontSize: 20,
                              color: ColorsApp.i.primary,
                            ),
                          ),
                        ),
                      );
                    }

                    if (snapshot.data == null || snapshot.data!.isEmpty) {
                      return SizedBox(
                        height: context.percentHeight(.65),
                        child: Center(
                          child: Text(
                            'Adicione seus Módulos',
                            style: TextStyles.i.textBold.copyWith(
                              fontSize: 20,
                              color: ColorsApp.i.primary,
                            ),
                          ),
                        ),
                      );
                    }

                    return Visibility(
                      visible:
                          snapshot.data != null && snapshot.data!.isNotEmpty,
                      child: ModuleCard(
                        modules: snapshot.data!,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: ColorsApp.i.blue400,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: FloatingActionButton(
          heroTag: '/home/modules',
          onPressed: () {
            Navigator.of(context).pushNamed('/home/modules/add');
          },
          backgroundColor: ColorsApp.i.secondary,
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
