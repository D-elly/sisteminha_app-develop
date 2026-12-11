import 'package:flutter/material.dart';

import '../styles/text_styles.dart';

class SisteminhaAppTextBox extends StatelessWidget {
  final TextEditingController controller;

  const SisteminhaAppTextBox({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Observação',
          style: TextStyles.i.textLabelFormFieldStyle,
        ),
        const SizedBox(
          height: 8,
        ),
        SizedBox(
          height: 150,
          child: TextFormField(
            controller: controller,
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            maxLines: null,
            minLines: null,
            expands: true,
            decoration: InputDecoration(
              hintText:
                  'Digite alguma informação importante, caso seja necessário',
              alignLabelWithHint: true,
            ),
          ),
        ),
      ],
    );
  }
}
