import 'package:flutter/material.dart';

import '../styles/colors_app.dart';
import '../styles/text_styles.dart';

class SisteminhaAppTitlePage extends StatelessWidget {
  final String _title;
  final String _description;

  const SisteminhaAppTitlePage({
    super.key,
    required String title,
    required String description,
  })  : _title = title,
        _description = description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _title,
          style: TextStyles.i.textSemiBold.copyWith(
            fontSize: 18,
            color: ColorsApp.i.gray800,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          _description,
          style: TextStyles.i.textRegular.copyWith(
            fontSize: 14,
            color: ColorsApp.i.gray500,
          ),
        ),
      ],
    );
  }
}
