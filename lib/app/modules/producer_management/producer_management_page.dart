import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import '../../core/ui/helpers/loader.dart';
import '../../core/ui/helpers/messages.dart';
import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';
import 'producer_management_controller.dart';
import 'widgets/producer_card.dart';

class ProducerManagementPage extends StatefulWidget {
  final ProducerManagementController _producerManagementController;

  const ProducerManagementPage({
    super.key,
    required ProducerManagementController producerManagementController,
  }) : _producerManagementController = producerManagementController;

  @override
  State<ProducerManagementPage> createState() => _ProducerManagementPageState();
}

class _ProducerManagementPageState extends State<ProducerManagementPage>
    with Loader, Messages {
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
                title: 'Gerenciamento de Produtores',
                description:
                    'Gerencie seus produtores, adicione novos agricultores à sua rede e visualize informações detalhadas de cada um deles',
              ),
              const SizedBox(
                height: 20,
              ),
              Center(
                child: StreamBuilder(
                  stream: context
                      .read<ProducerManagementController>()
                      .streamGetProducers(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return SizedBox(
                        height: context.percentHeight(.48),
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
                        height: context.percentHeight(.48),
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
                        height: context.percentHeight(.48),
                        child: Center(
                          child: Text(
                            'Adicione seus Produtores',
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
                        if (index == 0) {
                          return index == 0 && snapshot.data!.length > 1
                              ? ProducerCard(
                                  first: true,
                                  producerManagementController:
                                      widget._producerManagementController,
                                  producer: snapshot.data![index],
                                )
                              : ProducerCard(
                                  first: true,
                                  last: true,
                                  producerManagementController:
                                      widget._producerManagementController,
                                  producer: snapshot.data![index],
                                );
                        } else if (index == snapshot.data!.length - 1) {
                          return ProducerCard(
                            last: true,
                            producerManagementController:
                                widget._producerManagementController,
                            producer: snapshot.data![index],
                          );
                        } else {
                          return ProducerCard(
                            producerManagementController:
                                widget._producerManagementController,
                            producer: snapshot.data![index],
                          );
                        }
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
          heroTag: 'producer_management',
          onPressed: () {
            Navigator.of(context).pushNamed('/producer_management/add');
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
