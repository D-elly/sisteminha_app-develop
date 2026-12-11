import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../../../core/ui/widgets/sisteminha_app_text_box.dart';
import '../../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../../models/module_model.dart';
import 'home_modules_controller.dart';
import 'widgets/textform_field_modules.dart';
import '../../../core/ui/widgets/sisteminha_app_title_page.dart';

class AddModulePage extends StatefulWidget {
  const AddModulePage({super.key});

  @override
  State<AddModulePage> createState() => _AddModulePageState();
}

class _AddModulePageState extends State<AddModulePage> {
  final _formKey = GlobalKey<FormState>();
  final _formKeyModules = GlobalKey<FormState>();
  final _selectedModule = ValueNotifier<String?>(null);
  final _amountEC = TextEditingController();
  final _observationEC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _selectedModule.dispose();
    _amountEC.dispose();
    _observationEC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbarBack(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SisteminhaAppTitlePage(
                  title: 'Adicionar Módulo',
                  description: 'Preencha as informações abaixo',
                ),
                const SizedBox(
                  height: 16,
                ),
                TextformFieldModules(
                  formKey: _formKeyModules,
                  selectedModule: _selectedModule,
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Quantidade',
                  hintText: 'Digite a quantidade desse módulo',
                  controller: _amountEC,
                  validator: Validatorless.required('Quantidade obrigatória'),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextBox(controller: _observationEC),
                const SizedBox(
                  height: 24,
                ),
                SisteminhaAppButton(
                  onPressed: () {
                    final formValid =
                        _formKey.currentState?.validate() ?? false;
                    final formValidModules =
                        _formKeyModules.currentState?.validate() ?? false;

                    if (formValid && formValidModules) {
                      final module = ModuleModel(
                        name: _selectedModule.value!,
                        amount: int.parse(_amountEC.text),
                        observation: _observationEC.text,
                      );

                      context.read<HomeModulesController>().addModule(module);

                      Navigator.of(context).pop();
                    }
                  },
                  label: 'Adicionar',
                  width: context.screenWidth,
                  borderSide: BorderSide(
                    color: ColorsApp.i.green400,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
