import 'package:flutter/material.dart';

import '../../../core/ui/styles/colors_app.dart';

class IconBottomNavigatorBar extends StatelessWidget {
  final int _pageIndex;
  final int _selectedIndex;
  final Widget _icon;

  const IconBottomNavigatorBar({
    super.key,
    required int pageIndex,
    required int selectedIndex,
    required Widget icon,
  })  : _pageIndex = pageIndex,
        _selectedIndex = selectedIndex,
        _icon = icon;

  @override
  Widget build(BuildContext context) {
    return _selectedIndex == _pageIndex
        ? Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: ColorsApp.i.green50,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              SizedBox(
                width: 30,
                height: 30,
                child: _icon,
              ),
            ],
          )
        : SizedBox(
            width: 30,
            height: 30,
            child: _icon,
          );
  }
}
