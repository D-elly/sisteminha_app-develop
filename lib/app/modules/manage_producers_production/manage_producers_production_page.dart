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
import '../../models/producer_model.dart';
import 'manage_producers_production_controller.dart';
import 'widgets/general_producer_production_card.dart';

class ManageProducersProductionPage extends StatefulWidget {
  final ManageProducersProductionController
      _manageProducersProductionController;

  const ManageProducersProductionPage({
    super.key,
    required ManageProducersProductionController
        manageProducersProductionController,
  }) : _manageProducersProductionController =
            manageProducersProductionController;

  @override
  State<ManageProducersProductionPage> createState() =>
      _ManageProducersProductionPageState();
}

class _ManageProducersProductionPageState
    extends State<ManageProducersProductionPage> with Loader, Messages {
  int _numberOfProducersWithProduction(
      AsyncSnapshot<List<ProducerModel>?> snapshot) {
    int count = 0;

    for (int i = 0; i < (snapshot.data?.length ?? 0); i++) {
      final producerProduction = snapshot.data![i];

      for (int i = 0;
          i < (producerProduction.sisteminha.modules?.length ?? 0);
          i++) {
        if (producerProduction.sisteminha.modules![i].productions != null &&
            producerProduction.sisteminha.modules![i].productions!.isNotEmpty) {
          count++;
        }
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
                    'Gerencie a produção dos seus produtores, visualize informações detalhadas sobre o progresso das atividades de cada um',
              ),
              Center(
                child: StreamBuilder(
                  stream: context
                      .read<ManageProducersProductionController>()
                      .streamProducersProduction(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        height: context.percentHeight(.53),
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
                        height: context.percentHeight(.53),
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

                    if (_numberOfProducersWithProduction(snapshot) == 0) {
                      return SizedBox(
                        height: context.percentHeight(.53),
                        child: Center(
                          child: Text(
                            'Adicione as Produções dos seus Produtores',
                            style: TextStyles.i.textBold.copyWith(
                              fontSize: 20,
                              color: ColorsApp.i.primary,
                            ),
                            textAlign: TextAlign.center,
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
                        return GeneralProducerProductionCard(
                          producersProduction: snapshot.data![index],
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
          heroTag: 'manage_producers_production',
          onPressed: () async {
            final listNameProducersAndModules = await widget
                ._manageProducersProductionController
                .getNameAddedProducersAndModules();

            final listNameProducers =
                listNameProducersAndModules['listNameProducers'] ?? [];
            final listNameModules =
                listNameProducersAndModules['listNameModules'] ?? [];

            if (listNameProducers.isNotEmpty && listNameModules.isNotEmpty) {
              SisteminhaAppNavigator.to.pushNamed(
                '/manage_producers_production/add',
                arguments: listNameProducersAndModules,
              );
            } else {
              final String message;

              if (listNameProducers.isEmpty && listNameModules.isEmpty) {
                message = 'Adicione primeiramente seus produtores e modulos';
              } else if (listNameProducers.isEmpty) {
                message = 'Adicione primeiramente seus produtores';
              } else {
                message = 'Adicione primeiramente seus modulos';
              }

              showInfo(message);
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
