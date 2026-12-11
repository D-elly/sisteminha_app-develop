import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../core/ui/helpers/size_extensions.dart';
import '../../../../core/ui/styles/app_icons.dart';
import '../../../../core/ui/styles/colors_app.dart';
import '../../../../core/ui/styles/text_styles.dart';
import '../../../../models/module_model.dart';
import '../edit_module_page.dart';
import '../home_modules_controller.dart';
import 'delete_dialog_module.dart';

class ModuleCardTile extends StatelessWidget {
  final ModuleModel _module;

  const ModuleCardTile({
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

  @override
  Widget build(BuildContext context) {
    final homeModulesController = context.read<HomeModulesController>();

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: ColorsApp.i.gray200,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                margin: EdgeInsets.only(
                  left: context.percentWidth(0.0533),
                ),
                child: SvgPicture.asset(
                  _moduleIcon(),
                  colorFilter: ColorFilter.mode(
                    ColorsApp.i.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(
                width: context.percentWidth(0.0533),
              ),
              Text(
                _module.name,
                style: TextStyles.i.textMedium.copyWith(
                  fontSize: 14,
                  color: ColorsApp.i.primary,
                ),
              ),
            ],
          ),
          SizedBox(
            width: context.percentWidth(0.395),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: context.percentWidth(0.10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _module.amount.toString(),
                        style: TextStyles.i.textBold.copyWith(
                          fontSize: 12,
                          color: ColorsApp.i.gray700,
                        ),
                      ),
                    ],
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
                            settings: RouteSettings(name: '/home/modules/edit'),
                            builder: (context) => EditModulePage(
                              homeModulesController: homeModulesController,
                              module: _module,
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
                            return DeleteDialogModule(
                              context: context,
                              homeModulesController: homeModulesController,
                              module: _module,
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
          ),
        ],
      ),
    );
  }
}
