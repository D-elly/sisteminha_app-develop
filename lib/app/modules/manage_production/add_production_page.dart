import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../core/ui/widgets/sisteminha_app_button.dart';
import '../../core/ui/widgets/sisteminha_app_text_box.dart';
import '../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';
import '../../models/production_model.dart';
import 'manage_production_controller.dart';
import 'widgets/textform_field_calendars.dart';
import 'widgets/textform_field_modules.dart';

class AddProductionPage extends StatefulWidget {
  const AddProductionPage({super.key});

  @override
  State<AddProductionPage> createState() => _AddProductionPageState();
}

class _AddProductionPageState extends State<AddProductionPage> {
  final _formKey = GlobalKey<FormState>();
  final _formKeyModules = GlobalKey<FormState>();
  final _selectedModule = ValueNotifier<String?>(null);
  final _startDateEC = TextEditingController();
  final _endDateEC = TextEditingController();
  final _amountEC = TextEditingController();
  final _observationEC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _selectedModule.dispose();
    _startDateEC.dispose();
    _endDateEC.dispose();
    _amountEC.dispose();
    _observationEC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listNameModules =
        ModalRoute.of(context)?.settings.arguments as List<String>;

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
                  title: 'Adicionar Produção',
                  description: 'Preencha as informações abaixo',
                ),
                const SizedBox(
                  height: 16,
                ),
                TextformFieldModules(
                  formKey: _formKeyModules,
                  selectedModule: _selectedModule,
                  listNameModules: listNameModules,
                ),
                const SizedBox(
                  height: 12,
                ),
                TextformFieldCalendars(
                  controllerStartDate: _startDateEC,
                  controllerEndDate: _endDateEC,
                  onTapStartDate: () async {
                    final lastDate =
                        DateTime.now().add(const Duration(days: 10 * 365));

                    final DateTime? selectedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: lastDate,
                    );

                    if (selectedDate != null) {
                      _startDateEC.text =
                          DateFormat('dd/MM/y').format(selectedDate);
                    }
                  },
                  onTapEndDate: () async {
                    final lastDate =
                        DateTime.now().add(const Duration(days: 10 * 365));

                    final DateTime? selectedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: lastDate,
                    );

                    if (selectedDate != null) {
                      _endDateEC.text =
                          DateFormat('dd/MM/y').format(selectedDate);
                    }
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Quantidade produzida (Kg)',
                  hintText: 'Digite a quantidade (Kg)',
                  controller: _amountEC,
                  validator: Validatorless.required(
                      'Quantidade produzida obrigatória'),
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
                      final production = ProductionModel(
                        startDate:
                            DateFormat('dd/MM/y').parse(_startDateEC.text),
                        endDate: DateFormat('dd/MM/y').parse(_endDateEC.text),
                        amount: int.parse(_amountEC.text),
                        observation: _observationEC.text,
                      );

                      context.read<ManageProductionController>().addProduction(
                            _selectedModule.value!,
                            production,
                          );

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
