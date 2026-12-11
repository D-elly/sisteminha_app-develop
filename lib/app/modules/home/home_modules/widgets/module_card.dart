import 'package:flutter/material.dart';

import '../../../../core/ui/helpers/size_extensions.dart';
import '../../../../core/ui/styles/colors_app.dart';
import '../../../../core/ui/styles/text_styles.dart';
import '../../../../models/module_model.dart';
import 'module_card_tile.dart';

class ModuleCard extends StatelessWidget {
  final List<ModuleModel> _modules;

  const ModuleCard({
    super.key,
    required List<ModuleModel> modules,
  }) : _modules = modules;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.percentWidth(0.90),
      child: Column(
        children: [
          Container(
            color: ColorsApp.i.green100,
            height: 44,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.only(
                    left: context.percentWidth(0.0533),
                  ),
                  child: Text(
                    'MÓDULOS',
                    style: TextStyles.i.textBold.copyWith(
                      fontSize: 12,
                      color: ColorsApp.i.gray700,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    right: context.percentWidth(0.31),
                  ),
                  child: Text(
                    'QTD',
                    style: TextStyles.i.textBold.copyWith(
                      fontSize: 12,
                      color: ColorsApp.i.gray700,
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
            itemCount: _modules.length,
            itemBuilder: (context, index) {
              return ModuleCardTile(
                module: _modules[index],
              );
            },
          ),
        ],
      ),
    );
  }
}
