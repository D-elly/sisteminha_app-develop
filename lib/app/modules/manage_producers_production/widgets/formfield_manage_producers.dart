import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';

class FormfieldManageProducers extends StatelessWidget {
  final GlobalKey<FormState> _formKey;
  final ValueNotifier<String?> _selectedValue;
  final String _titleText;
  final String _hintText;
  final String _validatorText;
  final bool _onChanged;
  final List _listValues;

  const FormfieldManageProducers({
    super.key,
    required GlobalKey<FormState> formKey,
    required ValueNotifier<String?> selectedValue,
    required String titleText,
    required String hintText,
    required String validatorText,
    bool onChanged = true,
    required List<String> listValues,
  })  : _formKey = formKey,
        _selectedValue = selectedValue,
        _titleText = titleText,
        _hintText = hintText,
        _validatorText = validatorText,
        _onChanged = onChanged,
        _listValues = listValues;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _titleText,
          style: TextStyles.i.textLabelFormFieldStyle,
        ),
        const SizedBox(
          height: 8,
        ),
        Form(
          key: _formKey,
          child: ValueListenableBuilder(
            valueListenable: _selectedValue,
            builder: (_, value, __) {
              return DropdownButtonFormField(
                initialValue: value,
                validator: Validatorless.required(_validatorText),
                hint: Text(
                  _hintText,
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
                  ..._listValues,
                ]
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      ),
                    )
                    .toList(),
                onChanged: _onChanged
                    ? (newValue) {
                        _selectedValue.value = newValue.toString();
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
