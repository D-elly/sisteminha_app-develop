import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../core/ui/helpers/formatters/cpf_input_formatter.dart';
import '../../core/ui/helpers/formatters/phone_number_input_formatter.dart';
import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/app_icons.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../core/ui/widgets/sisteminha_app_checkbox.dart';
import '../../core/ui/widgets/sisteminha_app_textform_field.dart';
import '../../models/producer_model.dart';
import 'edit_producer_page.dart';
import 'producer_management_controller.dart';
import 'widgets/delete_dialog_producer.dart';
import 'widgets/production_card_information.dart';

class ProducerInformationPage extends StatefulWidget {
  final ProducerManagementController _producerManagementController;
  final ProducerModel _producer;

  const ProducerInformationPage({
    super.key,
    required ProducerManagementController producerManagementController,
    required ProducerModel producer,
  })  : _producerManagementController = producerManagementController,
        _producer = producer;

  @override
  State<ProducerInformationPage> createState() =>
      _ProducerInformationPageState();
}

class _ProducerInformationPageState extends State<ProducerInformationPage> {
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget._producer.name,
                    style: TextStyles.i.textSemiBold.copyWith(
                      fontSize: 18,
                      color: ColorsApp.i.gray800,
                    ),
                  ),
                  Row(
                    children: [
                      InkWell(
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              settings: RouteSettings(
                                  name: '/producer_management/edit'),
                              builder: (context) => EditProducerPage(
                                producerManagementController:
                                    widget._producerManagementController,
                                producer: widget._producer,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 24,
                          height: 24,
                          margin: EdgeInsets.only(
                            right: context.percentWidth(0.04),
                          ),
                          child: SvgPicture.asset(AppIcons.i.edit),
                        ),
                      ),
                      InkWell(
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        onTap: () {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) {
                              return DeleteDialogProducer(
                                context: context,
                                producerManagementController:
                                    widget._producerManagementController,
                                producerID: widget._producer.producerId!,
                                producerName: widget._producer.name,
                              );
                            },
                          );
                        },
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(AppIcons.i.delete),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              Text(
                'Dados pessoais',
                style: TextStyles.i.textSemiBold.copyWith(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              const SizedBox(
                height: 14,
              ),
              SisteminhaAppTextformField(
                label: 'Nome',
                controller: _nameEC,
                readOnly: true,
                fillColor: ColorsApp.i.gray50,
                style: TextStyle(
                  color: ColorsApp.i.gray700,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              SisteminhaAppTextformField(
                label: 'Contato',
                controller: _contactEC,
                readOnly: true,
                fillColor: ColorsApp.i.gray50,
                style: TextStyle(
                  color: ColorsApp.i.gray700,
                ),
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
                onChanged: null,
              ),
              const SizedBox(
                height: 12,
              ),
              SisteminhaAppTextformField(
                label: 'Associação',
                hintText: 'Digite o nome da associação',
                controller: _associationEC,
                keyboardType: TextInputType.text,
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
                label: 'Tanque',
                value: _tanque,
                onChanged: null,
              ),
              SisteminhaAppCheckbox(
                label: 'Galinheiro',
                value: _galinheiro,
                onChanged: null,
              ),
              SisteminhaAppCheckbox(
                label: 'Minhocário',
                value: _minhocario,
                onChanged: null,
              ),
              SisteminhaAppCheckbox(
                label: 'Composteira',
                value: _composteira,
                onChanged: null,
              ),
              const SizedBox(
                height: 12,
              ),
              SisteminhaAppTextformField(
                label: 'Data de instalação',
                prefixIcon: Icon(
                  Icons.calendar_month,
                  color: ColorsApp.i.gray500,
                ),
                controller: _installationDateEC,
                readOnly: true,
                fillColor: ColorsApp.i.gray50,
                style: TextStyle(
                  color: ColorsApp.i.gray700,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              SisteminhaAppTextformField(
                label: 'Área total de cultivo (m²)',
                controller: _totalCultivationAreaEC,
                readOnly: true,
                fillColor: ColorsApp.i.gray50,
                style: TextStyle(
                  color: ColorsApp.i.gray700,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              SisteminhaAppTextformField(
                label: 'Localização',
                prefixIcon: Icon(
                  Icons.add_location_alt_sharp,
                  color: ColorsApp.i.gray500,
                ),
                controller: _locationEC,
                readOnly: true,
                fillColor: ColorsApp.i.gray50,
                style: TextStyle(
                  color: ColorsApp.i.gray700,
                ),
              ),
              const SizedBox(
                height: 22,
              ),
              Visibility(
                visible:
                    widget._producer.sisteminha.modules?.first.productions !=
                            null &&
                        widget._producer.sisteminha.modules!.first.productions!
                            .isNotEmpty,
                child: Text(
                  'Produção',
                  style: TextStyles.i.textSemiBold.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
              Center(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget._producer.sisteminha.modules?.length ?? 0,
                  itemBuilder: (context, index) {
                    return Visibility(
                      visible: widget._producer.sisteminha.modules![index]
                                  .productions !=
                              null &&
                          widget._producer.sisteminha.modules![index]
                              .productions!.isNotEmpty,
                      child: ProductionCardInformation(
                        module: widget._producer.sisteminha.modules![index],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
