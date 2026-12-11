import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/app_icons.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../home_controller.dart';

class AcceptInvitationDialog extends Dialog {
  final HomeController homeController;

  AcceptInvitationDialog({
    super.key,
    required BuildContext context,
    required this.homeController,
  }) : super(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: context.percentWidth(.89),
            height: 405,
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorsApp.i.gray300,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: SizedBox(
                          width: 21,
                          height: 24,
                          child: SvgPicture.asset(AppIcons.i.x),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  RichText(
                    text: TextSpan(
                      text: 'Parabéns por tornar-se ',
                      style: TextStyles.i.textSemiBold.copyWith(
                        fontSize: 18,
                        color: ColorsApp.i.gray800,
                      ),
                      children: [
                        TextSpan(
                          text: 'Multiplicador',
                          style: TextStyles.i.textSemiBold.copyWith(
                            fontSize: 18,
                            color: ColorsApp.i.primary,
                          ),
                        ),
                        TextSpan(
                          text: '!',
                          style: TextStyles.i.textSemiBold.copyWith(
                            fontSize: 18,
                            color: ColorsApp.i.gray800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    'Você agora é responsável por gerenciar os produtores de sua área designada. Além disso, você tem a capacidade de adicionar novos produtores à sua rede, promovendo o crescimento e a colaboração entre todos. Sua liderança e conhecimento serão fundamentais para o sucesso e desenvolvimento contínuo da comunidade.',
                    style: TextStyles.i.textRegular.copyWith(
                      fontSize: 14,
                      color: ColorsApp.i.gray700,
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SisteminhaAppButton(
                    onPressed: () {
                      homeController.updateMultiplierStatus(false, true);

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/bottom_navigator_bar_for_multiplier',
                        (route) => false,
                      );
                    },
                    label: 'Explorar novos recursos',
                    width: context.percentWidth(1),
                    backgroundColor: ColorsApp.i.secondary,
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
