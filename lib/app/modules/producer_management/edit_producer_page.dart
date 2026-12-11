import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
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

class EditProducerPage extends StatefulWidget {
  final ProducerManagementController _producerManagementController;
  final ProducerModel _producer;

  const EditProducerPage({
    super.key,
    required ProducerManagementController producerManagementController,
    required ProducerModel producer,
  })  : _producerManagementController = producerManagementController,
        _producer = producer;

  @override
  State<EditProducerPage> createState() => _EditProducerPageState();
}

class _EditProducerPageState extends State<EditProducerPage>
    with Loader, Messages {
  final _formKey = GlobalKey<FormState>();
  var _nameEC = TextEditingController();
  var _contactEC = TextEditingController();
  var _cpfEC = TextEditingController();
  var _installationDateEC = TextEditingController();
  var _totalCultivationAreaEC = TextEditingController();
  var _locationEC = TextEditingController();
  var _associationEC = TextEditingController();

  bool _isAssociated = false;
  bool _tanque = false;
  bool _galinheiro = false;
  bool _minhocario = false;
  bool _composteira = false;

  @override
  void initState() {
    super.initState();

    widget._producerManagementController.addListener(
      () {
        final producerManagementController =
            widget._producerManagementController;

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

    _nameEC = TextEditingController(text: widget._producer.name);
    _contactEC = TextEditingController(
      text: PhoneNumberInputFormatter().formatNumber(
        widget._producer.contact,
      ),
    );
    _cpfEC = TextEditingController(
      text: CpfInputFormatter().formatCPF(
        widget._producer.cpf,
      ),
    );
    _installationDateEC = TextEditingController(
      text: DateFormat('dd/MM/y')
          .format(widget._producer.sisteminha.installationDate),
    );
    _totalCultivationAreaEC = TextEditingController(
      text: widget._producer.sisteminha.totalCultivationArea.toStringAsFixed(0),
    );
    _locationEC = TextEditingController(
        text: widget._producer.sisteminha.location.address);

    widget._producerManagementController.location =
        widget._producer.sisteminha.location;

    _associationEC = TextEditingController(text: widget._producer.association);

    _isAssociated = widget._producer.isAssociated;
    _tanque = widget._producer.sisteminha.tanque;
    _galinheiro = widget._producer.sisteminha.galinheiro;
    _minhocario = widget._producer.sisteminha.minhocario;
    _composteira = widget._producer.sisteminha.composteira;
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
                  title: 'Editar Produtor',
                  description: 'Edite as informações abaixo',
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
                  controller: _cpfEC,
                  readOnly: true,
                  fillColor: ColorsApp.i.gray50,
                  style: TextStyle(
                    color: ColorsApp.i.gray700,
                  ),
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
                    await widget._producerManagementController.myLocation();

                    if (widget._producerManagementController.location != null) {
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
                      final regExp = RegExp(r'\D');

                      final updateSisteminha = SisteminhaModel(
                        installationDate: DateFormat('dd/MM/y')
                            .parse(_installationDateEC.text),
                        totalCultivationArea:
                            double.parse(_totalCultivationAreaEC.text),
                        location:
                            widget._producerManagementController.location!,
                        tanque: _tanque,
                        galinheiro: _galinheiro,
                        minhocario: _minhocario,
                        composteira: _composteira,
                      );

                      final updateProducer = ProducerModel(
                        name: _nameEC.text,
                        contact: _contactEC.text.replaceAll(regExp, ''),
                        cpf: _cpfEC.text.replaceAll(regExp, ''),
                        dateAdded: widget._producer.dateAdded,
                        sisteminha: updateSisteminha,
                        association: _associationEC.text,
                        isAssociated: _isAssociated,
                      );

                      widget._producerManagementController.updateProducer(
                        widget._producer.producerId!,
                        updateProducer,
                      );

                      Navigator.of(context).popUntil((route) =>
                          route.settings.name ==
                          '/bottom_navigator_bar_for_multiplier');
                    }
                  },
                  label: 'Confirmar',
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
