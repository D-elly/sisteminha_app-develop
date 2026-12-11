import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';

class TextformFieldModules extends StatelessWidget {
  final GlobalKey<FormState> _formKey;
  final ValueNotifier<String?> _selectedModule;
  final bool _onChanged;
  final List<String> _listNameModules;

  const TextformFieldModules({
    super.key,
    required GlobalKey<FormState> formKey,
    required ValueNotifier<String?> selectedModule,
    bool onChanged = true,
    required List<String> listNameModules,
  })  : _formKey = formKey,
        _selectedModule = selectedModule,
        _onChanged = onChanged,
        _listNameModules = listNameModules;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Módulo',
          style: TextStyles.i.textLabelFormFieldStyle,
        ),
        const SizedBox(
          height: 8,
        ),
        Form(
          key: _formKey,
          child: ValueListenableBuilder(
            valueListenable: _selectedModule,
            builder: (_, moduleValue, __) {
              return DropdownButtonFormField(
                initialValue: moduleValue,
                validator: Validatorless.required('Módulo obrigatório'),
                hint: Text(
                  'Selecione o módulo',
                  style: TextStyles.i.textRegular.copyWith(
                    fontSize: 14,
                    color: ColorsApp.i.gray500,
                  ),
                ),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: ColorsApp.i.gray500,
                  size: 24,
                ),
                items: [
                  ..._listNameModules,
                ]
                    .map(
                      (module) => DropdownMenuItem(
                        value: module,
                        child: Text(module),
                      ),
                    )
                    .toList(),
                onChanged: _onChanged
                    ? (newModule) {
                        _selectedModule.value = newModule.toString();
                      }
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
