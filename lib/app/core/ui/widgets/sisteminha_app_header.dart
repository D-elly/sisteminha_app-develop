import 'package:flutter/material.dart';

import '../styles/text_styles.dart';

class SisteminhaAppHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const SisteminhaAppHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.i.textTitle,
        ),
        Text(
          subtitle,
          style: TextStyles.i.textSubtitle,
        ),
      ],
    );
  }
}
