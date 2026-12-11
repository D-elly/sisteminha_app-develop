import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import '../../core/navigator/sisteminha_app_navigator.dart';
import '../../core/ui/helpers/loader.dart';
import '../../core/ui/helpers/messages.dart';
import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';
import '../../models/module_model.dart';
import 'manage_production_controller.dart';
import 'widgets/production_card.dart';

class ManageProductionPage extends StatefulWidget {
  final ManageProductionController _manageProductionController;

  const ManageProductionPage({
    super.key,
    required ManageProductionController manageProductionController,
  }) : _manageProductionController = manageProductionController;

  @override
  State<ManageProductionPage> createState() => _ManageProductionPageState();
}

class _ManageProductionPageState extends State<ManageProductionPage>
    with Loader, Messages {
  int _quantityProduced(AsyncSnapshot<List<ModuleModel>> snapshot) {
    int count = 0;

    for (int i = 0; i < (snapshot.data?.length ?? 0); i++) {
      if (snapshot.data![i].productions != null &&
          snapshot.data![i].productions!.isNotEmpty) {
        count++;
      }
    }

    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                title: 'Gerenciamento de Produção',
                description:
                    'Registre sua produção e acompanhe o progresso para otimizar o desempenho da unidade produtiva',
              ),
              Center(
                child: StreamBuilder(
                  stream: context
                      .read<ManageProductionController>()
                      .streamGetModules(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        height: context.percentHeight(.58),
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
                        height: context.percentHeight(.58),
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

                    if (_quantityProduced(snapshot) == 0) {
                      return SizedBox(
                        height: context.percentHeight(.58),
                        child: Center(
                          child: Text(
                            'Adicione suas Produções',
                            style: TextStyles.i.textBold.copyWith(
                              fontSize: 20,
                              color: ColorsApp.i.primary,
                            ),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        return Visibility(
                          visible: snapshot.data![index].productions != null &&
                              snapshot.data![index].productions!.isNotEmpty,
                          child: ProductionCard(
                            module: snapshot.data![index],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 20,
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
          heroTag: 'manage_production',
          onPressed: () async {
            final listNameModules =
                await widget._manageProductionController.getNameAddedModules();

            if (listNameModules.isNotEmpty) {
              SisteminhaAppNavigator.to.pushNamed(
                '/manage_production/add',
                arguments: listNameModules,
              );
            } else {
              showInfo('Adicione primeiramente seus modulos');
            }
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
