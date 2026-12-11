import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';

class TextformFieldCalendars extends StatelessWidget {
  final TextEditingController controllerStartDate;
  final TextEditingController controllerEndDate;
  final void Function() onTapStartDate;
  final void Function() onTapEndDate;

  const TextformFieldCalendars({
    super.key,
    required this.controllerStartDate,
    required this.controllerEndDate,
    required this.onTapStartDate,
    required this.onTapEndDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Período de produção',
          style: TextStyles.i.textLabelFormFieldStyle,
        ),
        const SizedBox(
          height: 8,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: context.percentWidth(0.43),
              child: TextFormField(
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                controller: controllerStartDate,
                validator: Validatorless.required('Data de início obrigatória'),
                onTap: onTapStartDate,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: 'Início',
                  prefixIcon: Icon(
                    Icons.calendar_month,
                    color: ColorsApp.i.gray500,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: context.percentWidth(0.43),
              child: TextFormField(
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                controller: controllerEndDate,
                validator: Validatorless.required('Data de fim obrigatória'),
                onTap: onTapEndDate,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: 'Fim',
                  prefixIcon: Icon(
                    Icons.calendar_month,
                    color: ColorsApp.i.gray500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
