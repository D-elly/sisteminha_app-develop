import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/ui/helpers/formatters/cpf_input_formatter.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../models/producer_model.dart';
import '../producer_information_page.dart';
import '../producer_management_controller.dart';

class ProducerCard extends StatelessWidget {
  final bool _first;
  final bool _last;
  final ProducerManagementController _producerManagementController;
  final ProducerModel _producer;

  const ProducerCard({
    super.key,
    bool first = false,
    bool last = false,
    required ProducerManagementController producerManagementController,
    required ProducerModel producer,
  })  : _first = first,
        _last = last,
        _producerManagementController = producerManagementController,
        _producer = producer;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            settings: RouteSettings(
                name: '/producer_management/producer_information'),
            builder: (context) => ProducerInformationPage(
              producerManagementController: _producerManagementController,
              producer: _producer,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.all(
        Radius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: ColorsApp.i.blue100,
          borderRadius: BorderRadius.vertical(
            top: _first ? Radius.circular(12) : Radius.circular(0),
            bottom: _last ? Radius.circular(12) : Radius.circular(0),
          ),
          border: _last
              ? null
              : Border(
                  bottom: BorderSide(
                    color: Colors.white,
                  ),
                ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 12,
                left: 12,
                right: 12,
              ),
              child: Text(
                _producer.name,
                style: TextStyles.i.textSemiBold.copyWith(
                  fontSize: 16,
                  color: ColorsApp.i.gray900,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 8,
                left: 12,
              ),
              child: Text(
                CpfInputFormatter().formatCPF(_producer.cpf),
                style: TextStyles.i.textRegular.copyWith(
                  fontSize: 12,
                  color: ColorsApp.i.gray700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 4,
                left: 12,
                bottom: 15,
              ),
              child: Text(
                DateFormat('\'Adicionado\' d \'de\' MMMM \'de\' y \'às\' HH:mm',
                        'pt_BR')
                    .format(_producer.dateAdded!),
                style: TextStyles.i.textRegular.copyWith(
                  fontSize: 12,
                  color: ColorsApp.i.gray500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
