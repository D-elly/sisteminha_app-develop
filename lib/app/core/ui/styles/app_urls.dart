import 'package:flutter/widgets.dart';

class AppUrls {
  static AppUrls? _instance;

  AppUrls._();

  static AppUrls get i {
    _instance ??= AppUrls._();
    return _instance!;
  }

  static const _sisteminhaLogoAsset = 'assets/images/sisteminha_icone.png';

  /// Foto de perfil do usuário ou, se ele não tiver, a logo local do app.
  ImageProvider profileImage(String? photoURL) =>
      photoURL != null && photoURL.isNotEmpty
          ? NetworkImage(photoURL)
          : const AssetImage(_sisteminhaLogoAsset);
}
