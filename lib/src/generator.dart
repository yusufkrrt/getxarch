import 'dart:io';

import 'package:getxarch/src/templates.dart';

/// Holds a relative file path and its content.
class _FileSpec {
  const _FileSpec(this.path, this.content);
  final String path;
  final String content;
}

/// Generates the full GetX project structure inside [outputDir].
class ProjectGenerator {
  ProjectGenerator({
    required this.packageName,
    required this.outputDir,
  });

  final String packageName;
  final String outputDir;

  Future<void> generate() async {
    final specs = _buildSpecs(packageName);
    var created = 0;
    var skipped = 0;

    for (final spec in specs) {
      final file = File('$outputDir/${spec.path}'.replaceAll('/', Platform.pathSeparator));
      if (file.existsSync()) {
        skipped++;
        continue;
      }
      await file.parent.create(recursive: true);
      await file.writeAsString(spec.content);
      stdout.writeln('  + ${spec.path}');
      created++;
    }

    stdout.writeln('');
    stdout.writeln('  $created dosya oluşturuldu${skipped > 0 ? ', $skipped atlandı' : ''}.');
  }

  /// Returns every file that makes up the full project skeleton.
  List<_FileSpec> _buildSpecs(String p) => [
        // ── ROOT ──────────────────────────────────────────
        _FileSpec('lib/main.dart', T.mainDart(p)),

        // ── APP ───────────────────────────────────────────
        _FileSpec('lib/app/app.dart', T.appDart(p)),
        _FileSpec('lib/app/di.dart', T.diDart()),

        // ── CORE ──────────────────────────────────────────
        _FileSpec('lib/app/core/core.dart', T.coreBarrel()),
        _FileSpec('lib/app/core/config/config.dart', T.configBarrel()),
        _FileSpec('lib/app/core/config/size.dart', T.sizeDart()),
        _FileSpec('lib/app/core/constants/constants.dart', T.constantsBarrel()),
        _FileSpec('lib/app/core/constants/asset.dart', T.assetDart()),
        _FileSpec('lib/app/core/constants/color.dart', T.colorDart()),
        _FileSpec('lib/app/core/constants/text_style.dart', T.textStyleDart()),
        _FileSpec('lib/app/core/helpers/helpers.dart', T.helpersBarrel()),
        _FileSpec('lib/app/core/helpers/dialog.dart', T.dialogHelperDart()),
        _FileSpec('lib/app/core/theme/theme.dart', T.themeDart(p)),
        _FileSpec('lib/app/core/theme/data.dart', T.themeDataDart(p)),
        _FileSpec('lib/app/core/widgets/widgets.dart', T.coreWidgetsBarrel()),
        _FileSpec('lib/app/core/widgets/app_bar.dart', T.appBarWidgetDart(p)),
        _FileSpec('lib/app/core/widgets/text_field.dart', T.textFieldWidgetDart()),
        _FileSpec('lib/app/core/widgets/custom_dialog.dart', T.customDialogWidgetDart()),

        // ── DATA ──────────────────────────────────────────
        _FileSpec('lib/app/data/data.dart', T.dataBarrel()),
        _FileSpec('lib/app/data/enums/enums.dart', T.enumsBarrel()),
        _FileSpec('lib/app/data/exceptions/exceptions.dart', T.exceptionsBarrel()),
        _FileSpec('lib/app/data/extensions/extensions.dart', T.extensionsBarrel()),
        _FileSpec('lib/app/data/interceptors/interceptors.dart', T.interceptorsBarrel()),
        _FileSpec('lib/app/data/models/models.dart', T.modelsBarrel()),
        _FileSpec('lib/app/data/providers/providers.dart', T.providersBarrel()),
        _FileSpec('lib/app/data/repositories/repositories.dart', T.repositoriesBarrel()),
        _FileSpec('lib/app/data/services/services.dart', T.servicesBarrel()),
        _FileSpec('lib/app/data/services/local/local.dart', T.localServicesBarrel()),
        _FileSpec('lib/app/data/services/local/cache.dart', T.localCacheDart()),
        _FileSpec('lib/app/data/services/local/error.dart', T.localErrorDart()),

        // ── MODULES ───────────────────────────────────────
        _FileSpec('lib/app/modules/modules.dart', T.modulesBarrel()),

        // Splash
        _FileSpec('lib/app/modules/splash/splash.dart', T.splashBarrel()),
        _FileSpec('lib/app/modules/splash/bindings.dart', T.splashBindings(p)),
        _FileSpec('lib/app/modules/splash/controller.dart', T.splashController(p)),
        _FileSpec('lib/app/modules/splash/screen.dart', T.splashScreen(p)),

        // Login
        _FileSpec('lib/app/modules/login/login.dart', T.loginBarrel()),
        _FileSpec('lib/app/modules/login/bindings.dart', T.loginBindings(p)),
        _FileSpec('lib/app/modules/login/controller.dart', T.loginController(p)),
        _FileSpec('lib/app/modules/login/screen.dart', T.loginScreen(p)),
        _FileSpec('lib/app/modules/login/widgets/widgets.dart', T.loginWidgetsBarrel()),
        _FileSpec('lib/app/modules/login/widgets/button.dart', T.loginButtonDart(p)),
        _FileSpec('lib/app/modules/login/widgets/textfield/textfield.dart', T.loginTextfieldBarrel()),
        _FileSpec('lib/app/modules/login/widgets/textfield/username.dart', T.loginUsernameTextFieldDart(p)),
        _FileSpec('lib/app/modules/login/widgets/textfield/password.dart', T.loginPasswordTextFieldDart(p)),

        // Dashboard
        _FileSpec('lib/app/modules/dashboard/dashboard.dart', T.dashboardBarrel()),
        _FileSpec('lib/app/modules/dashboard/bindings.dart', T.dashboardBindings(p)),
        _FileSpec('lib/app/modules/dashboard/controller.dart', T.dashboardController()),
        _FileSpec('lib/app/modules/dashboard/screen.dart', T.dashboardScreen(p)),
        _FileSpec('lib/app/modules/dashboard/widgets/widgets.dart', T.dashboardWidgetsBarrel()),

        // Home
        _FileSpec('lib/app/modules/home/home.dart', T.homeBarrel()),
        _FileSpec('lib/app/modules/home/bindings.dart', T.homeBindings(p)),
        _FileSpec('lib/app/modules/home/controller.dart', T.homeController()),
        _FileSpec('lib/app/modules/home/screen.dart', T.homeScreen(p)),
        _FileSpec('lib/app/modules/home/widgets/widgets.dart', T.homeWidgetsBarrel()),

        // Fatal Error
        _FileSpec('lib/app/modules/fatal_error/fatal_error.dart', T.fatalErrorBarrel()),
        _FileSpec('lib/app/modules/fatal_error/bindings.dart', T.fatalErrorBindings(p)),
        _FileSpec('lib/app/modules/fatal_error/controller.dart', T.fatalErrorController()),
        _FileSpec('lib/app/modules/fatal_error/screen.dart', T.fatalErrorScreen(p)),

        // ── ROUTES ────────────────────────────────────────
        _FileSpec('lib/app/routes/routes.dart', T.routesBarrel()),
        _FileSpec('lib/app/routes/app_paths.dart', T.appPathsDart()),
        _FileSpec('lib/app/routes/app_pages.dart', T.appPagesDart(p)),
      ];
}
