import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/navigator/sisteminha_app_navigator.dart';
import '../../../core/ui/helpers/formatters/cpf_input_formatter.dart';
import '../../../core/ui/helpers/formatters/phone_number_input_formatter.dart';
import '../../../core/ui/helpers/loader.dart';
import '../../../core/ui/helpers/messages.dart';
import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../../../core/ui/widgets/sisteminha_app_checkbox.dart';
import '../../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../../core/ui/widgets/sisteminha_app_header.dart';
import 'register_controller.dart';

class RegisterPage2 extends StatefulWidget {
  const RegisterPage2({super.key});

  @override
  State<RegisterPage2> createState() => _RegisterPage2State();
}

class _RegisterPage2State extends State<RegisterPage2> with Loader, Messages {
  final _formKey = GlobalKey<FormState>();
  final _emailEC = TextEditingController();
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
  bool _finished = false;

  @override
  void initState() {
    super.initState();

    context.read<RegisterController>().addListener(
      () {
        if (!mounted) return;

        final registerController = context.read<RegisterController>();

        final isSuccess = registerController.isSuccess;
        final error = registerController.error;
        final loading = registerController.loading;

        if (loading) {
          showLoader();
        } else {
          hideLoader();
        }

        if (isSuccess) {
          if (_finished) return;
          _finished = true;
          Navigator.of(context).pushNamedAndRemoveUntil(
            '/bottom_navigator_bar_for_producer',
            (route) => false,
          );
        } else if (error != null && error.isNotEmpty) {
          showError(error);
        }
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _emailEC.dispose();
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
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: context.percentHeight(.0583),
                ),
                const SisteminhaAppHeader(
                  title: 'Cadastre-se,',
                  subtitle: 'Preencha os dados abaixo!',
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 24),
                  height: 6,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.white,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ColorsApp.i.primary,
                      ),
                      value: 1,
                    ),
                  ),
                ),
                SisteminhaAppTextformField(
                  label: 'E-mail',
                  hintText: 'Digite seu e-mail',
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailEC,
                  validator: Validatorless.multiple([
                    Validatorless.required('E-mail obrigatório'),
                    Validatorless.email('E-mail inválido'),
                  ]),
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
                    final registerController =
                        context.read<RegisterController>();

                    await registerController.myLocation();

                    if (registerController.location != null) {
                      final address = await SisteminhaAppNavigator.to
                          .pushNamed('/location_detail') as String?;

                      if (mounted && address != null) {
                        _locationEC.text = address;
                      }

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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SisteminhaAppButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      labelAndIcon: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 16,
                          ),
                          Text('Anterior'),
                        ],
                      ),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      borderSide: BorderSide(
                        color: ColorsApp.i.gray200,
                      ),
                    ),
                    SisteminhaAppButton(
                      onPressed: () {
                        final formValid =
                            _formKey.currentState?.validate() ?? false;

                        if (formValid) {
                          final registerController =
                              context.read<RegisterController>();

                          final regExp = RegExp(r'\D');

                          registerController.email = _emailEC.text;
                          registerController.contact =
                              _contactEC.text.replaceAll(regExp, '');
                          registerController.cpf =
                              _cpfEC.text.replaceAll(regExp, '');
                          registerController.installationDate =
                              DateFormat('dd/MM/y')
                                  .parse(_installationDateEC.text);
                          registerController.totalCultivationArea =
                              double.parse(_totalCultivationAreaEC.text);
                          registerController.association = _associationEC.text;
                          registerController.isAssociated = _isAssociated;
                          registerController.tanque = _tanque;
                          registerController.galinheiro = _galinheiro;
                          registerController.minhocario = _minhocario;
                          registerController.composteira = _composteira;

                          registerController.registerUser();
                        }
                      },
                      label: 'Finalizar',
                      width: 155,
                      backgroundColor: ColorsApp.i.secondary,
                      foregroundColor: Colors.white,
                      borderSide: BorderSide(
                        color: ColorsApp.i.blue400,
                      ),
                    ),
                  ],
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
