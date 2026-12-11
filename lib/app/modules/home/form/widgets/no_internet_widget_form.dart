import 'package:flutter/material.dart';

import '../../../../core/ui/styles/colors_app.dart';
import '../../../../core/ui/styles/text_styles.dart';
import '../../../../core/ui/widgets/sisteminha_app_button.dart';

class NoInternetWidgetForm extends StatelessWidget {
  final Function()? _onPressed;

  const NoInternetWidgetForm({
    super.key,
    required Function()? onPressed,
  }) : _onPressed = onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.signal_wifi_connected_no_internet_4,
            size: 80,
            color: Colors.orange,
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            "Sem conexão com a internet",
            style: TextStyles.i.textBold.copyWith(
              fontSize: 18,
              color: ColorsApp.i.gray800,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            "Verifique sua conexão e tente novamente",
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
            label: "Tentar novamente",
            borderSide: BorderSide(
              color: ColorsApp.i.green400,
            ),
          ),
        ],
      ),
    );
  }
}
