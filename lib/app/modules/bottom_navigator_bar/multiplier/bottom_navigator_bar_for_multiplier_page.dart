import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/auth/sisteminha_app_auth_provider.dart';
import '../../../core/ui/styles/app_icons.dart';
import '../../../core/ui/styles/app_urls.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/widgets/sisteminha_app_appbar.dart';
import '../../faq/faq_page.dart';
import '../../home/home_controller.dart';
import '../../manage_producers_production/manage_producers_production_controller.dart';
import '../../manage_producers_production/manage_producers_production_page.dart';
import '../../manage_production/manage_production_controller.dart';
import '../../manage_production/manage_production_page.dart';
import '../../home/home_page.dart';
import '../../producer_management/producer_management_controller.dart';
import '../../producer_management/producer_management_page.dart';
import '../../store/store_page.dart';
import '../widgets/icon_bottom_navigator_bar.dart';

class BottomNavigatorBarForMultiplierPage extends StatefulWidget {
  const BottomNavigatorBarForMultiplierPage({super.key});

  @override
  State<BottomNavigatorBarForMultiplierPage> createState() =>
      _BottomNavigatorBarForMultiplierPageState();
}

class _BottomNavigatorBarForMultiplierPageState
    extends State<BottomNavigatorBarForMultiplierPage> {
  int _selectedIndex = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbar(),
      bottomNavigationBar: SizedBox(
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          showUnselectedLabels: false,
          showSelectedLabels: false,
          backgroundColor: Colors.white,
          iconSize: 30,
          items: [
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 0,
                selectedIndex: _selectedIndex,
                icon: SvgPicture.asset(
                  AppIcons.i.shoppingCart,
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 0 ? ColorsApp.i.primary : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 1,
                selectedIndex: _selectedIndex,
                icon: SvgPicture.asset(
                  AppIcons.i.chatsCircle,
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 1 ? ColorsApp.i.primary : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 2,
                selectedIndex: _selectedIndex,
                icon: Icon(
                  Icons.list_alt_rounded,
                  color:
                      _selectedIndex == 2 ? ColorsApp.i.primary : Colors.black,
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 3,
                selectedIndex: _selectedIndex,
                icon: SvgPicture.asset(
                  AppIcons.i.listProductors,
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 3 ? ColorsApp.i.primary : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 4,
                selectedIndex: _selectedIndex,
                icon: SvgPicture.asset(
                  AppIcons.i.list,
                  colorFilter: ColorFilter.mode(
                    _selectedIndex == 4 ? ColorsApp.i.primary : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: '',
              icon: IconBottomNavigatorBar(
                pageIndex: 5,
                selectedIndex: _selectedIndex,
                icon: Selector<SisteminhaAppAuthProvider, String>(
                  selector: (context, sisteminhaAppAuthProvider) {
                    return sisteminhaAppAuthProvider.user?.photoURL ??
                        AppUrls.i.sisteminhaLogo;
                  },
                  builder: (_, value, __) {
                    return CircleAvatar(
                      backgroundImage: NetworkImage(value),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const StorePage(),
          const FaqPage(),
          ManageProducersProductionPage(
            manageProducersProductionController:
                context.read<ManageProducersProductionController>(),
          ),
          ProducerManagementPage(
            producerManagementController:
                context.read<ProducerManagementController>(),
          ),
          ManageProductionPage(
            manageProductionController:
                context.read<ManageProductionController>(),
          ),
          HomePage(
            homeController: context.read<HomeController>(),
          ),
        ],
      ),
    );
  }
}
