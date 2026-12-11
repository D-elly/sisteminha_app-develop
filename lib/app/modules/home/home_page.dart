import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/auth/sisteminha_app_auth_provider.dart';
import '../../core/ui/styles/app_icons.dart';
import '../../core/ui/styles/app_urls.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import 'home_controller.dart';
import 'widgets/home_card.dart';

class HomePage extends StatelessWidget {
  final HomeController _homeController;

  const HomePage({
    super.key,
    required HomeController homeController,
  }) : _homeController = homeController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 112,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: ColorsApp.i.gray200,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Selector<SisteminhaAppAuthProvider, String>(
                      selector: (context, sisteminhaAppAuthProvider) {
                        return sisteminhaAppAuthProvider.user?.photoURL ??
                            AppUrls.i.sisteminhaLogo;
                      },
                      builder: (_, value, __) {
                        return SizedBox(
                          width: 64,
                          height: 64,
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(value),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Selector<SisteminhaAppAuthProvider, String>(
                            selector: (context, sisteminhaAppAuthProvider) {
                              return sisteminhaAppAuthProvider
                                      .user?.displayName ??
                                  'Não informado';
                            },
                            builder: (_, value, __) {
                              return Text(
                                value,
                                style: TextStyles.i.textSemiBold.copyWith(
                                  fontSize: 16,
                                  color: ColorsApp.i.gray900,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              );
                            },
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          StreamBuilder(
                            stream: _homeController.streamGetUser(),
                            builder: (context, snapshot) {
                              return Text(
                                snapshot.data?.isMultiplier ?? false
                                    ? 'Multiplicador'
                                    : 'Produtor',
                                style: TextStyles.i.textRegular.copyWith(
                                  fontSize: 12,
                                  color: ColorsApp.i.gray500,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed('/home/modules');
              },
              child: HomeCard(
                title: 'Módulos',
                subtitle: 'Gerenciar os modulos que você possui',
                icon: AppIcons.i.fishTankBlack,
                notification: false,
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed('/home/form');
              },
              child: HomeCard(
                title: 'Formulário',
                subtitle: 'Responda a esse prévio formulário',
                icon: AppIcons.i.assignment,
                notification: false,
              ),
            ),
            StreamBuilder(
              stream: _homeController.streamGetUser(),
              builder: (context, snapshot) {
                return InkWell(
                  onTap: (snapshot.data?.invitation != null &&
                              snapshot.data!.invitation) &&
                          (snapshot.data?.isMultiplier != null &&
                              snapshot.data!.isMultiplier == false)
                      ? () {
                          Navigator.of(context).pushNamed('/home/invitation');
                        }
                      : null,
                  child: HomeCard(
                    title: 'Torne-se Multiplicador',
                    subtitle: 'Você foi convidado, abra!',
                    icon: AppIcons.i.markEmailUnread,
                    notification: (snapshot.data?.invitation != null &&
                            snapshot.data!.invitation) &&
                        (snapshot.data?.isMultiplier != null &&
                            snapshot.data!.isMultiplier == false),
                  ),
                );
              },
            ),
            const SizedBox(
              height: 20,
            ),
            TextButton(
              onPressed: () {
                context.read<SisteminhaAppAuthProvider>().logout();
              },
              child: Text(
                'Sair',
                style: TextStyles.i.textStyleModulesHomeCard.copyWith(
                  color: ColorsApp.i.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
