import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import 'card_badge.dart';

class HomeCard extends StatelessWidget {
  final String _title;
  final String _subtitle;
  final String _icon;
  final bool _notification;

  const HomeCard({
    super.key,
    required String title,
    required String subtitle,
    required String icon,
    required bool notification,
  })  : _title = title,
        _subtitle = subtitle,
        _icon = icon,
        _notification = notification;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 60,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: ColorsApp.i.gray200,
              ),
            ),
          ),
          child: Row(
            children: [
              const SizedBox(
                width: 16,
              ),
              SizedBox(
                width: 24,
                height: 24,
                child: SvgPicture.asset(
                  _icon,
                  colorFilter: ColorFilter.mode(
                    Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(
                width: 12,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title,
                    style: TextStyles.i.textSemiBold.copyWith(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Text(
                    _subtitle,
                    style: TextStyles.i.textSemiBold.copyWith(
                      fontSize: 12,
                      color: ColorsApp.i.gray500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Visibility(
          visible: _notification,
          child: Positioned(
            right: 16,
            top: 16,
            child: CardBadge(
              number: 1,
              color: ColorsApp.i.primary,
            ),
          ),
        ),
      ],
    );
  }
}
