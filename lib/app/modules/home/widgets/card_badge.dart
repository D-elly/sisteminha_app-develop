import 'package:flutter/material.dart';

import '../../../core/ui/styles/text_styles.dart';

class CardBadge extends StatelessWidget {
  final int number;
  final Color color;

  const CardBadge({
    super.key,
    required this.number,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$number',
          style: TextStyles.i.textSemiBold.copyWith(
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
