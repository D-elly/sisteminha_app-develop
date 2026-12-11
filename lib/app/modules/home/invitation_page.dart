import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/app_icons.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../core/ui/widgets/sisteminha_app_button.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';
import 'home_controller.dart';
import 'widgets/accept_invitation_dialog.dart';
import 'widgets/decline_invitation_dialog.dart';

class InvitationPage extends StatelessWidget {
  const InvitationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = context.read<HomeController>();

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
                title: 'Torne-se Multiplicador',
                description:
                    'Parabéns, você foi selecionado para se tornar um multiplicador, espalhe seus conhecimentos para próximos',
              ),
              SizedBox(
                height: context.percentHeight(0.15),
              ),
              Column(
                children: [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: SvgPicture.asset(
                      AppIcons.i.markEmailUnread,
                      colorFilter: ColorFilter.mode(
                        ColorsApp.i.gray500,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    'Você aceita se tornar um Multiplicador para espalhar seus conhecimentos?',
                    style: TextStyles.i.textSemiBold.copyWith(
                      fontSize: 16,
                      color: ColorsApp.i.gray900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SisteminhaAppButton(
                        onPressed: () {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) {
                              return DeclineInvitationDialog(
                                context: context,
                                homeController: homeController,
                              );
                            },
                          );
                        },
                        label: 'Recusar',
                        width: context.percentWidth(.42),
                        backgroundColor: ColorsApp.i.red500,
                        borderSide: BorderSide(
                          color: ColorsApp.i.red600,
                        ),
                      ),
                      SisteminhaAppButton(
                        onPressed: () {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) {
                              return AcceptInvitationDialog(
                                context: context,
                                homeController: homeController,
                              );
                            },
                          );
                        },
                        label: 'Aceitar',
                        width: context.percentWidth(.42),
                        backgroundColor: ColorsApp.i.primary,
                        borderSide: BorderSide(
                          color: ColorsApp.i.green400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
