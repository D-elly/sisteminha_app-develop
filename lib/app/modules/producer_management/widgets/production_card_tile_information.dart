import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../models/production_model.dart';

class ProductionCardTileInformation extends StatelessWidget {
  final ProductionModel _production;

  const ProductionCardTileInformation({
    super.key,
    required ProductionModel production,
  }) : _production = production;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: context.percentWidth(0.0533),
              ),
              SizedBox(
                width: context.percentWidth(0.19),
                child: Row(
                  children: [
                    Text(
                      '${_production.amount.toString()} Kg',
                      style: TextStyles.i.textRegular.copyWith(
                        fontSize: 14,
                        color: ColorsApp.i.gray700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          DateFormat('dd/MM/y - ')
                              .format(_production.startDate!),
                          style: TextStyles.i.textRegular.copyWith(
                            fontSize: 14,
                            color: ColorsApp.i.gray700,
                          ),
                        ),
                        Text(
                          DateFormat('dd/MM/y').format(_production.endDate!),
                          style: TextStyles.i.textRegular.copyWith(
                            fontSize: 14,
                            color: ColorsApp.i.gray700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
