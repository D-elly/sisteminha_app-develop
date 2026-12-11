class AppUrls {
  static AppUrls? _instance;

  AppUrls._();

  static AppUrls get i {
    _instance ??= AppUrls._();
    return _instance!;
  }

  String get sisteminhaLogo =>
      'https://firebasestorage.googleapis.com/v0/b/sisteminha-app-20c6b.appspot.com/o/sisteminha_images%2Fsisteminha_logo.png?alt=media&token=780b0df6-4a89-49e6-9586-a4427f6ea349';
}
