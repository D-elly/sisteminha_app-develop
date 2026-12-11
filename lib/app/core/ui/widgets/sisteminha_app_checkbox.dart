import 'package:flutter/material.dart';

import '../styles/text_styles.dart';

class SisteminhaAppCheckbox extends StatelessWidget {
  final String label;
  final bool value;
  final Function(bool?)? onChanged;

  const SisteminhaAppCheckbox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        value
            ? Text('$label? Sim (X) Não ( )',
                style: TextStyles.i.textLabelFormFieldStyle)
            : Text('$label? Sim ( ) Não (X)',
                style: TextStyles.i.textLabelFormFieldStyle),
        Checkbox(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
