import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/app_icons.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../models/production_model.dart';
import '../edit_production_page.dart';
import '../manage_production_controller.dart';
import 'delete_dialog_production.dart';

class ProductionCardTile extends StatelessWidget {
  final ProductionModel _production;
  final String _moduleID;

  const ProductionCardTile({
    super.key,
    required ProductionModel production,
    required String moduleID,
  })  : _production = production,
        _moduleID = moduleID;

  @override
  Widget build(BuildContext context) {
    final manageProductionController =
        context.read<ManageProductionController>();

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
                width: context.percentWidth(0.33),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          DateFormat('dd/MM/y').format(_production.startDate!),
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
          Row(
            children: [
              InkWell(
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      settings: RouteSettings(name: '/manage_production/edit'),
                      builder: (context) => EditProductionPage(
                        manageProductionController: manageProductionController,
                        production: _production,
                        moduleID: _moduleID,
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
                      return DeleteDialogProduction(
                        context: context,
                        manageProductionController: manageProductionController,
                        moduleID: _moduleID,
                        productionID: _production.productionID!,
                      );
                    },
                  );
                },
                child: Container(
                  width: 24,
                  height: 24,
                  margin: EdgeInsets.only(
                    right: context.percentWidth(0.0533),
                  ),
                  child: SvgPicture.asset(AppIcons.i.delete),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
