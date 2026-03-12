// tool/build_bricks.dart
//
// Mason brick dosyalarını templates.dart'tan otomatik üretir.
// Çalıştır: dart run tool/build_bricks.dart
//
// Nasıl çalışır?
//   T.* metodlarına '{{package_name}}' ve '{{name.pascalCase()}}' gibi
//   Mason değişken sözdizimlerini pkg/cls olarak geçiriz.
//   Methodlar bu stringleri içeriklerine gömer → çıktı doğrudan
//   Mason mustache template'i olur, ayrı dönüşüm gerekmez.

// ignore_for_file: avoid_print

import 'dart:io';

import 'package:getxarch/src/templates.dart';

const _pkg = '{{package_name}}';
const _cls = '{{name.pascalCase()}}';
const _mod = '{{name}}';

Future<void> main() async {
  print('Mason brick dosyaları oluşturuluyor...\n');
  await _buildInitBrick();
  await _buildModuleBrick();
  print('\n✓ Tamamlandı.');
}

// ─────────────────────────────────────────────────
// getxarch_init  –  tam proje iskeleti
// ─────────────────────────────────────────────────

Future<void> _buildInitBrick() async {
  const root = 'bricks/getxarch_init/__brick__';
  print('[$root]');

  final files = <String, String>{
    // ROOT
    'lib/main.dart': T.mainDart(_pkg),

    // APP
    'lib/app/app.dart': T.appDart(_pkg),
    'lib/app/di.dart': T.diDart(),

    // CORE
    'lib/app/core/core.dart': T.coreBarrel(),
    'lib/app/core/config/config.dart': T.configBarrel(),
    'lib/app/core/config/size.dart': T.sizeDart(),
    'lib/app/core/constants/constants.dart': T.constantsBarrel(),
    'lib/app/core/constants/asset.dart': T.assetDart(),
    'lib/app/core/constants/color.dart': T.colorDart(),
    'lib/app/core/constants/text_style.dart': T.textStyleDart(),
    'lib/app/core/helpers/helpers.dart': T.helpersBarrel(),
    'lib/app/core/helpers/dialog.dart': T.dialogHelperDart(),
    'lib/app/core/theme/theme.dart': T.themeDart(_pkg),
    'lib/app/core/theme/data.dart': T.themeDataDart(_pkg),
    'lib/app/core/widgets/widgets.dart': T.coreWidgetsBarrel(),
    'lib/app/core/widgets/app_bar.dart': T.appBarWidgetDart(_pkg),
    'lib/app/core/widgets/text_field.dart': T.textFieldWidgetDart(),
    'lib/app/core/widgets/custom_dialog.dart': T.customDialogWidgetDart(),

    // DATA
    'lib/app/data/data.dart': T.dataBarrel(),
    'lib/app/data/enums/enums.dart': T.enumsBarrel(),
    'lib/app/data/exceptions/exceptions.dart': T.exceptionsBarrel(),
    'lib/app/data/extensions/extensions.dart': T.extensionsBarrel(),
    'lib/app/data/interceptors/interceptors.dart': T.interceptorsBarrel(),
    'lib/app/data/models/models.dart': T.modelsBarrel(),
    'lib/app/data/providers/providers.dart': T.providersBarrel(),
    'lib/app/data/repositories/repositories.dart': T.repositoriesBarrel(),
    'lib/app/data/services/services.dart': T.servicesBarrel(),
    'lib/app/data/services/local/local.dart': T.localServicesBarrel(),
    'lib/app/data/services/local/cache.dart': T.localCacheDart(),
    'lib/app/data/services/local/error.dart': T.localErrorDart(),

    // MODULES
    'lib/app/modules/modules.dart': T.modulesBarrel(),
    // splash
    'lib/app/modules/splash/splash.dart': T.splashBarrel(),
    'lib/app/modules/splash/bindings.dart': T.splashBindings(_pkg),
    'lib/app/modules/splash/controller.dart': T.splashController(_pkg),
    'lib/app/modules/splash/screen.dart': T.splashScreen(_pkg),
    // login
    'lib/app/modules/login/login.dart': T.loginBarrel(),
    'lib/app/modules/login/bindings.dart': T.loginBindings(_pkg),
    'lib/app/modules/login/controller.dart': T.loginController(_pkg),
    'lib/app/modules/login/screen.dart': T.loginScreen(_pkg),
    'lib/app/modules/login/widgets/widgets.dart': T.loginWidgetsBarrel(),
    'lib/app/modules/login/widgets/button.dart': T.loginButtonDart(_pkg),
    'lib/app/modules/login/widgets/textfield/textfield.dart': T.loginTextfieldBarrel(),
    'lib/app/modules/login/widgets/textfield/username.dart': T.loginUsernameTextFieldDart(_pkg),
    'lib/app/modules/login/widgets/textfield/password.dart': T.loginPasswordTextFieldDart(_pkg),
    // home
    'lib/app/modules/home/home.dart': T.homeBarrel(),
    'lib/app/modules/home/bindings.dart': T.homeBindings(_pkg),
    'lib/app/modules/home/controller.dart': T.homeController(),
    'lib/app/modules/home/screen.dart': T.homeScreen(_pkg),
    'lib/app/modules/home/widgets/widgets.dart': T.homeWidgetsBarrel(),
    // dashboard
    'lib/app/modules/dashboard/dashboard.dart': T.dashboardBarrel(),
    'lib/app/modules/dashboard/bindings.dart': T.dashboardBindings(_pkg),
    'lib/app/modules/dashboard/controller.dart': T.dashboardController(),
    'lib/app/modules/dashboard/screen.dart': T.dashboardScreen(_pkg),
    'lib/app/modules/dashboard/widgets/widgets.dart': T.dashboardWidgetsBarrel(),
    // fatal_error
    'lib/app/modules/fatal_error/fatal_error.dart': T.fatalErrorBarrel(),
    'lib/app/modules/fatal_error/bindings.dart': T.fatalErrorBindings(_pkg),
    'lib/app/modules/fatal_error/controller.dart': T.fatalErrorController(),
    'lib/app/modules/fatal_error/screen.dart': T.fatalErrorScreen(_pkg),

    // ROUTES
    'lib/app/routes/routes.dart': T.routesBarrel(),
    'lib/app/routes/app_paths.dart': T.appPathsDart(),
    'lib/app/routes/app_pages.dart': T.appPagesDart(_pkg),
  };

  await _writeFiles(root, files);
}

// ─────────────────────────────────────────────────
// getxarch_module  –  tek modül
// ─────────────────────────────────────────────────

Future<void> _buildModuleBrick() async {
  const root = 'bricks/getxarch_module/__brick__';
  print('\n[$root]');

  final files = <String, String>{
    'lib/app/modules/$_mod/$_mod.dart': T.moduleBarrel(_mod),
    'lib/app/modules/$_mod/bindings.dart': T.moduleBindings(_pkg, _cls),
    'lib/app/modules/$_mod/controller.dart': T.moduleController(_cls),
    'lib/app/modules/$_mod/screen.dart': T.moduleScreen(_pkg, _cls),
    'lib/app/modules/$_mod/widgets/widgets.dart': T.moduleWidgetsBarrel(),
  };

  await _writeFiles(root, files);
}

// ─────────────────────────────────────────────────
// HELPERS
// ─────────────────────────────────────────────────

Future<void> _writeFiles(String root, Map<String, String> files) async {
  var count = 0;
  for (final entry in files.entries) {
    final path = '$root/${entry.key}'.replaceAll('/', Platform.pathSeparator);
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsString(entry.value);
    stdout.writeln('  + ${entry.key}');
    count++;
  }
  print('  → $count dosya oluşturuldu.');
}
