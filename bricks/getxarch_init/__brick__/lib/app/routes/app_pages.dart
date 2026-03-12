import 'package:{{package_name}}/app/modules/modules.dart';
import 'package:{{package_name}}/app/routes/app_paths.dart';
import 'package:get/get.dart';
import 'routes.dart';

class AppPages {
  AppPages._();

  static const String initialRoute = AppPaths.splash;

  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: AppPaths.splash,
      page: SplashScreen.new,
      binding: SplashBindings(),
    ),
    GetPage<void>(
      name: AppPaths.login,
      page: LoginScreen.new,
      binding: LoginBindings(),
    ),
    GetPage<void>(
      name: AppPaths.home,
      page: HomeScreen.new,
      binding: HomeBindings(),
    ),
    GetPage<void>(
      name: AppPaths.dashboard,
      page: DashboardScreen.new,
      binding: DashboardBindings(),
    ),
    GetPage<void>(
      name: AppPaths.fatalError,
      page: FatalErrorScreen.new,
      binding: FatalErrorBindings(),
    ),
  ];
}
