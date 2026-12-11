import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/app_icons.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../models/module_model.dart';
import 'production_card_tile.dart';

class ProductionCard extends StatelessWidget {
  final ModuleModel _module;

  const ProductionCard({
    super.key,
    required ModuleModel module,
  }) : _module = module;

  String _moduleIcon() {
    if (_module.name == 'Minhocário') {
      return AppIcons.i.earthworms;
    } else if (_module.name == 'Tanque') {
      return AppIcons.i.fishTank;
    } else if (_module.name == 'Galinheiro') {
      return AppIcons.i.chickenEggs;
    } else {
      return AppIcons.i.composting;
    }
  }

  int _totalQuantity() {
    final total = _module.productions!
        .map((production) => production.amount)
        .fold(0, (prev, current) => prev + current);

    return total;
  }

  int _numberOfDays() {
    final total = _module.productions!.map((production) {
      return production.endDate!.difference(production.startDate!).inDays;
    }).fold(0, (prev, current) => prev + current);

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                _moduleIcon(),
                colorFilter: ColorFilter.mode(
                  ColorsApp.i.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            Text(
              _module.name,
              style: TextStyles.i.textSemiBold.copyWith(
                fontSize: 16,
                color: ColorsApp.i.primary,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 12,
        ),
        SizedBox(
          width: context.percentWidth(0.90),
          child: Column(
            children: [
              Container(
                height: 40,
                color: ColorsApp.i.green100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                        left: context.percentWidth(0.0533),
                      ),
                      child: Text(
                        'QTD',
                        style: TextStyles.i.textSemiBold.copyWith(
                          fontSize: 12,
                          color: ColorsApp.i.gray900,
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(
                        right: context.percentWidth(0.33),
                      ),
                      child: Text(
                        'TEMPO (INÍCIO - FIM)',
                        style: TextStyles.i.textSemiBold.copyWith(
                          fontSize: 12,
                          color: ColorsApp.i.gray900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _module.productions?.length ?? 0,
                itemBuilder: (context, index) {
                  return ProductionCardTile(
                    production: _module.productions![index],
                    moduleID: _module.name,
                  );
                },
              ),
              Container(
                height: 40,
                color: ColorsApp.i.gray100,
                child: Row(
                  children: [
                    SizedBox(
                      width: context.percentWidth(0.0533),
                    ),
                    SizedBox(
                      width: context.percentWidth(0.19),
                      child: Row(
                        children: [
                          Text(
                            '${_totalQuantity()} Kg',
                            style: TextStyles.i.textSemiBold.copyWith(
                              fontSize: 12,
                              color: ColorsApp.i.gray900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: context.percentWidth(0.33),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${_numberOfDays()} dias',
                            style: TextStyles.i.textSemiBold.copyWith(
                              fontSize: 12,
                              color: ColorsApp.i.gray900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: context.percentWidth(0.26),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'TOTAL',
                            style: TextStyles.i.textSemiBold.copyWith(
                              fontSize: 12,
                              color: ColorsApp.i.gray900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
