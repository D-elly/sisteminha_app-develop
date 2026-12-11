import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/app_icons.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../manage_production_controller.dart';

class DeleteDialogProduction extends Dialog {
  final ManageProductionController manageProductionController;
  final String moduleID;
  final String productionID;

  DeleteDialogProduction({
    super.key,
    required BuildContext context,
    required this.manageProductionController,
    required this.moduleID,
    required this.productionID,
  }) : super(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: context.percentWidth(.89),
            height: 232,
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
                  Text(
                    'Excluir a produção',
                    style: TextStyles.i.textSemiBold.copyWith(
                      fontSize: 18,
                      color: ColorsApp.i.gray800,
                    ),
                  ),
                  const SizedBox(
                    height: 21,
                  ),
                  RichText(
                    text: TextSpan(
                      text:
                          'Você tem certeza que deseja excluir a produção de ',
                      style: TextStyles.i.textRegular.copyWith(
                        fontSize: 14,
                        color: ColorsApp.i.gray700,
                      ),
                      children: [
                        TextSpan(
                          text: moduleID,
                          style: TextStyles.i.textBold.copyWith(
                            fontSize: 14,
                            color: ColorsApp.i.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SisteminhaAppButton(
                    onPressed: () {
                      manageProductionController.deleteProduction(
                          moduleID, productionID);

                      Navigator.of(context).pop();
                    },
                    label: 'Excluir',
                    height: 48,
                    width: context.screenWidth,
                    backgroundColor: ColorsApp.i.red500,
                    borderSide: BorderSide(
                      color: ColorsApp.i.red600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
}
