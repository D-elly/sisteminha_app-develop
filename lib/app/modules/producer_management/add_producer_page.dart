import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../core/navigator/sisteminha_app_navigator.dart';
import '../../core/ui/helpers/formatters/cpf_input_formatter.dart';
import '../../core/ui/helpers/formatters/phone_number_input_formatter.dart';
import '../../core/ui/helpers/loader.dart';
import '../../core/ui/helpers/messages.dart';
import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../core/ui/widgets/sisteminha_app_button.dart';
import '../../core/ui/widgets/sisteminha_app_checkbox.dart';
import '../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';
import '../../models/producer_model.dart';
import '../../models/sisteminha_model.dart';
import 'producer_management_controller.dart';

class AddProducerPage extends StatefulWidget {
  const AddProducerPage({super.key});

  @override
  State<AddProducerPage> createState() => _AddProducerPageState();
}

class _AddProducerPageState extends State<AddProducerPage>
    with Loader, Messages {
  final _formKey = GlobalKey<FormState>();
  final _nameEC = TextEditingController();
  final _contactEC = TextEditingController();
  final _cpfEC = TextEditingController();
  final _installationDateEC = TextEditingController();
  final _totalCultivationAreaEC = TextEditingController();
  final _locationEC = TextEditingController();
  final _associationEC = TextEditingController();

  bool _isAssociated = false;
  bool _tanque = false;
  bool _galinheiro = false;
  bool _minhocario = false;
  bool _composteira = false;

  @override
  void initState() {
    super.initState();

    context.read<ProducerManagementController>().addListener(
      () {
        final producerManagementController =
            context.read<ProducerManagementController>();

        final isSuccess = producerManagementController.isSuccess;
        final error = producerManagementController.error;
        final loading = producerManagementController.loading;

        if (loading) {
          showLoader();
        } else {
          hideLoader();
        }

        if (isSuccess) {
        } else if (error != null && error.isNotEmpty) {
          showError(error);
        }
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _nameEC.dispose();
    _contactEC.dispose();
    _cpfEC.dispose();
    _installationDateEC.dispose();
    _totalCultivationAreaEC.dispose();
    _locationEC.dispose();
    _associationEC.dispose();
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
                  title: 'Adicionar Produtor',
                  description: 'Preencha as informações abaixo',
                ),
                const SizedBox(
                  height: 16,
                ),
                SisteminhaAppTextformField(
                  label: 'Nome',
                  hintText: 'Digite seu nome',
                  controller: _nameEC,
                  validator: Validatorless.required('Nome obrigatório'),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Contato',
                  hintText: '(00) 00000-0000',
                  keyboardType: TextInputType.number,
                  controller: _contactEC,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    PhoneNumberInputFormatter(),
                  ],
                  validator: Validatorless.multiple([
                    Validatorless.required('Contato obrigatório'),
                    Validatorless.regex(
                      RegExp(r'^\(\d{2}\) \d{5}-\d{4}$'),
                      'Número de celular inválido',
                    ),
                  ]),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'CPF',
                  hintText: '000.000.000-00',
                  keyboardType: TextInputType.number,
                  controller: _cpfEC,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    CpfInputFormatter(),
                  ],
                  validator: Validatorless.multiple([
                    Validatorless.required('CPF obrigatório'),
                    Validatorless.cpf('CPF inválido'),
                  ]),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppCheckbox(
                  label: 'Associado',
                  value: _isAssociated,
                  onChanged: (bool? newValue) {
                    setState(() {
                      if (newValue == false) _associationEC.clear();

                      _isAssociated = newValue ?? false;
                    });
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Associação',
                  hintText: 'Digite o nome da associação',
                  keyboardType: TextInputType.text,
                  controller: _associationEC,
                  readOnly: _isAssociated ? false : true,
                  fillColor: _isAssociated ? null : ColorsApp.i.gray50,
                  style: _isAssociated
                      ? null
                      : TextStyle(
                          color: ColorsApp.i.gray700,
                        ),
                  validator: _isAssociated
                      ? Validatorless.multiple([
                          Validatorless.required('Associação obrigatório'),
                        ])
                      : null,
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppCheckbox(
                  label: 'Tanque',
                  value: _tanque,
                  onChanged: (bool? newValue) {
                    setState(() {
                      _tanque = newValue ?? false;
                    });
                  },
                ),
                SisteminhaAppCheckbox(
                  label: 'Galinheiro',
                  value: _galinheiro,
                  onChanged: (bool? newValue) {
                    setState(() {
                      _galinheiro = newValue ?? false;
                    });
                  },
                ),
                SisteminhaAppCheckbox(
                  label: 'Minhocário',
                  value: _minhocario,
                  onChanged: (bool? newValue) {
                    setState(() {
                      _minhocario = newValue ?? false;
                    });
                  },
                ),
                SisteminhaAppCheckbox(
                  label: 'Composteira',
                  value: _composteira,
                  onChanged: (bool? newValue) {
                    setState(() {
                      _composteira = newValue ?? false;
                    });
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Data de instalação',
                  hintText: 'Selecione a data',
                  prefixIcon: Icon(
                    Icons.calendar_month,
                    color: ColorsApp.i.gray500,
                  ),
                  readOnly: true,
                  controller: _installationDateEC,
                  validator:
                      Validatorless.required('Data de instalação obrigatória'),
                  onTap: () async {
                    final lastDate =
                        DateTime.now().add(const Duration(days: 10 * 365));

                    final DateTime? selectedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: lastDate,
                    );

                    if (selectedDate != null) {
                      _installationDateEC.text =
                          DateFormat('dd/MM/y').format(selectedDate);
                    }
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Área total de cultivo (m²)',
                  hintText: 'Digite a área total (m²)',
                  keyboardType: TextInputType.number,
                  controller: _totalCultivationAreaEC,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  validator: Validatorless.required(
                      'Área total de cultivo obrigatória'),
                ),
                const SizedBox(
                  height: 12,
                ),
                SisteminhaAppTextformField(
                  label: 'Localização',
                  hintText: 'Selecione a localização',
                  readOnly: true,
                  controller: _locationEC,
                  validator: Validatorless.required('Localização obrigatória'),
                  onTap: () async {
                    final producerManagementController =
                        context.read<ProducerManagementController>();

                    await producerManagementController.myLocation();

                    if (producerManagementController.location != null) {
                      _locationEC.text = await SisteminhaAppNavigator.to
                          .pushNamed('/location_detail_producer') as String;

                      return;
                    }

                    showError(
                        'Erro ao buscar localização. Precisamos que você ative o GPS');
                  },
                  prefixIcon: Icon(
                    Icons.add_location_alt_sharp,
                    color: ColorsApp.i.gray500,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                SisteminhaAppButton(
                  onPressed: () {
                    final formValid =
                        _formKey.currentState?.validate() ?? false;

                    if (formValid) {
                      final producerManagementController =
                          context.read<ProducerManagementController>();

                      final regExp = RegExp(r'\D');

                      final newSisteminha = SisteminhaModel(
                        installationDate: DateFormat('dd/MM/y')
                            .parse(_installationDateEC.text),
                        totalCultivationArea:
                            double.parse(_totalCultivationAreaEC.text),
                        location: producerManagementController.location!,
                        tanque: _tanque,
                        galinheiro: _galinheiro,
                        minhocario: _minhocario,
                        composteira: _composteira,
                      );

                      final newProducer = ProducerModel(
                        name: _nameEC.text,
                        contact: _contactEC.text.replaceAll(regExp, ''),
                        cpf: _cpfEC.text.replaceAll(regExp, ''),
                        dateAdded: DateTime.now(),
                        sisteminha: newSisteminha,
                        association: _associationEC.text,
                        isAssociated: _isAssociated,
                      );

                      producerManagementController.addProducer(newProducer);

                      Navigator.of(context).pop();
                    }
                  },
                  label: 'Finalizar',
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
