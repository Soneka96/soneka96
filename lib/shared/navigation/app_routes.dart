class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String packageDetail = '/packages/:packageId';

  static String packageDetailPath(String packageId) => '/packages/$packageId';
}
