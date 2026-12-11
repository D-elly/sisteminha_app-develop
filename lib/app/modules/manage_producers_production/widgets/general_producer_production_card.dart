import 'package:flutter/material.dart';

import '../../../models/producer_model.dart';
import 'producer_production_card.dart';

class GeneralProducerProductionCard extends StatelessWidget {
  final ProducerModel _producersProduction;

  const GeneralProducerProductionCard({
    super.key,
    required ProducerModel producersProduction,
  }) : _producersProduction = producersProduction;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _producersProduction.sisteminha.modules?.length ?? 0,
            itemBuilder: (context, index) {
              return Visibility(
                visible: _producersProduction
                            .sisteminha.modules![index].productions !=
                        null &&
                    _producersProduction
                        .sisteminha.modules![index].productions!.isNotEmpty,
                child: ProducerProductionCard(
                  producerID: _producersProduction.producerId!,
                  module: _producersProduction.sisteminha.modules![index],
                  producerName: _producersProduction.name,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
