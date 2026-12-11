import 'package:flutter/material.dart';

import '../styles/colors_app.dart';
import '../styles/text_styles.dart';

class SisteminhaAppAppbarBack extends AppBar {
  SisteminhaAppAppbarBack({super.key})
      : super(
          title: Text(
            'Voltar',
            style: TextStyles.i.textSemiBold.copyWith(
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          backgroundColor: ColorsApp.i.green50,
          toolbarHeight: 56,
          elevation: 0,
        );
}
