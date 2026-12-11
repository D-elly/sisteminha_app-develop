import 'package:flutter/material.dart';

import '../../../../core/ui/styles/colors_app.dart';
import '../../../../core/ui/styles/text_styles.dart';
import '../../../../core/ui/widgets/sisteminha_app_button.dart';

class ErrorWidgetForm extends StatelessWidget {
  final Function()? _onPressed;

  const ErrorWidgetForm({
    super.key,
    required Function()? onPressed,
  }) : _onPressed = onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: ColorsApp.i.red500,
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            "Erro ao carregar o formulário",
            style: TextStyles.i.textBold.copyWith(
              fontSize: 18,
              color: ColorsApp.i.gray800,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            "Tente novamente em alguns instantes",
            textAlign: TextAlign.center,
            style: TextStyles.i.textRegular.copyWith(
              fontSize: 14,
              color: ColorsApp.i.gray500,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          SisteminhaAppButton(
            onPressed: _onPressed,
            label: "Recarregar",
            borderSide: BorderSide(
              color: ColorsApp.i.green400,
            ),
          ),
        ],
      ),
    );
  }
}
