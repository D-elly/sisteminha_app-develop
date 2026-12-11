class AppIcons {
  static AppIcons? _instance;

  AppIcons._();

  static AppIcons get i {
    _instance ??= AppIcons._();
    return _instance!;
  }

  String get fishTankBlack => 'assets/icons/fish_tank_black.svg';
  String get assignment => 'assets/icons/assignment.svg';
  String get markEmailUnread => 'assets/icons/mark_email_unread.svg';
  String get settings => 'assets/icons/settings.svg';
  String get list => 'assets/icons/list.svg';
  String get listProductors => 'assets/icons/list_productors.svg';
  String get chatsCircle => 'assets/icons/chats_circle.svg';
  String get shoppingCart => 'assets/icons/shopping_cart.svg';
  String get edit => 'assets/icons/edit.svg';
  String get delete => 'assets/icons/delete.svg';
  String get x => 'assets/icons/x.svg';
  String get fishTank => 'assets/icons/fish_tank.svg';
  String get composting => 'assets/icons/composting.svg';
  String get broilerChickens => 'assets/icons/broiler_chickens.svg';
  String get chickenEggs => 'assets/icons/chicken_eggs.svg';
  String get earthworms => 'assets/icons/earthworms.svg';
}
