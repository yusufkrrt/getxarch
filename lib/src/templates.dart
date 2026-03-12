// ignore_for_file: lines_longer_than_80_chars

/// All file content templates for GetX architecture scaffolding.
/// Package name is injected via [pkg] parameter.
/// Class name prefix is injected via [cls] parameter.
class T {
  T._();

  // ─────────────────────────────────────────────
  // ROOT
  // ─────────────────────────────────────────────

  static String mainDart(String pkg) => """import 'dart:async';

import 'package:$pkg/app/app.dart';
import 'package:$pkg/app/di.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> main() async {
  await _bootstrap();
}

Future<void> _bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    Get.log('[FlutterError] \${details.exceptionAsString()}', isError: true);
  };

  await DependencyInjection.init();
  runApp(const App());
}
""";

  // ─────────────────────────────────────────────
  // APP
  // ─────────────────────────────────────────────

  static String appDart(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
        title: 'App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppPages.initialRoute,
        getPages: AppPages.routes,
        defaultTransition: Transition.cupertino,
      );
}
""";

  static String diDart() => """import 'package:get/get.dart';

class DependencyInjection {
  DependencyInjection._();

  static Future<void> init() async {
    // Register your global services here
  }
}
""";

  // ─────────────────────────────────────────────
  // CORE
  // ─────────────────────────────────────────────

  static String coreBarrel() => """export 'config/config.dart';
export 'constants/constants.dart';
export 'helpers/helpers.dart';
export 'theme/theme.dart';
export 'widgets/widgets.dart';
""";

  static String configBarrel() => """export 'size.dart';
""";

  static String sizeDart() => """import 'package:flutter/material.dart';

class SizeConfig {
  SizeConfig._();

  static double getScaleFactor(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 1.0;
    if (width < 900) return 1.2;
    return 1.4;
  }

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;
}
""";

  static String constantsBarrel() => """export 'asset.dart';
export 'color.dart';
export 'text_style.dart';
""";

  static String assetDart() => """abstract class AssetConstants {
  AssetConstants._();

  // Add your asset paths here
  // static const String logo = 'assets/svgs/logos/logo.svg';
}
""";

  static String colorDart() => """import 'package:flutter/material.dart';

abstract class ColorConstants {
  ColorConstants._();

  static const Color primary = Color(0xFFB71C1C);
  static const Color primaryLight = Color(0xFFFDE8E9);
  static const Color backgroundColor = Color(0xFFF5F7FA);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE6E9EA);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFB71C1C);
}
""";

  static String textStyleDart() => """import 'package:flutter/material.dart';

abstract class TextStyleConstants {
  TextStyleConstants._();

  static const TextStyle defaultStyle = TextStyle(
    color: Color(0xFF1A1A2E),
  );

  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xFF1A1A2E),
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Color(0xFF1A1A2E),
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Color(0xFF6B7280),
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0xFF6B7280),
  );
}
""";

  static String helpersBarrel() => """export 'dialog.dart';
""";

  static String dialogHelperDart() => """import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DialogHelper {
  DialogHelper._();

  static Future<void> showError(String message) async {
    await Get.dialog<void>(
      AlertDialog(
        title: const Text('Hata'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  static Future<bool?> showConfirm({
    required String title,
    required String message,
  }) =>
      Get.dialog<bool>(
        AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Get.back<bool>(result: false),
              child: const Text('İptal'),
            ),
            TextButton(
              onPressed: () => Get.back<bool>(result: true),
              child: const Text('Evet'),
            ),
          ],
        ),
      );
}
""";

  static String themeBarrel() => """export 'data.dart';
export 'theme.dart';
""";

  static String themeDataDart(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:flutter/material.dart';

class AppThemeData {
  AppThemeData._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorConstants.primary,
        ),
        scaffoldBackgroundColor: ColorConstants.backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      );
}
""";

  static String themeDart(String pkg) => """import 'package:$pkg/app/core/theme/data.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => AppThemeData.light;
}
""";

  static String coreWidgetsBarrel() => """export 'app_bar.dart';
export 'custom_dialog.dart';
export 'text_field.dart';
""";

  static String appBarWidgetDart(String pkg) => """import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    required this.context,
    this.titleWidget,
    this.titleLeftPadding = 0,
    this.actions,
    super.key,
  });

  final BuildContext context;
  final Widget? titleWidget;
  final double titleLeftPadding;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Padding(
          padding: EdgeInsets.only(left: titleLeftPadding),
          child: titleWidget,
        ),
        actions: actions,
      );
}
""";

  static String textFieldWidgetDart() => """import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.controller,
    this.labelText,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.validator,
    super.key,
  });

  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        obscureText: obscureText,
        onChanged: onChanged,
        validator: validator,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE6E9EA)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE6E9EA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB71C1C), width: 1.5),
          ),
        ),
      );
}
""";

  static String customDialogWidgetDart() => """import 'package:flutter/material.dart';

enum DialogState { loading, success, error }

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    required this.state,
    required this.message,
    this.onDismiss,
    super.key,
  });

  final DialogState state;
  final String message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (state == DialogState.loading)
              const CircularProgressIndicator(color: Color(0xFFB71C1C))
            else
              Icon(
                state == DialogState.success
                    ? Icons.check_circle_outline
                    : Icons.error_outline,
                color: state == DialogState.success
                    ? Colors.green
                    : const Color(0xFFB71C1C),
                size: 48,
              ),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            if (state != DialogState.loading && onDismiss != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onDismiss,
                child: const Text('Tamam'),
              ),
            ],
          ],
        ),
      );
}
""";

  // ─────────────────────────────────────────────
  // DATA
  // ─────────────────────────────────────────────

  static String dataBarrel() => """export 'enums/enums.dart';
export 'exceptions/exceptions.dart';
export 'extensions/extensions.dart';
export 'interceptors/interceptors.dart';
export 'models/models.dart';
export 'providers/providers.dart';
export 'repositories/repositories.dart';
export 'services/services.dart';
""";

  static String enumsBarrel() => """// export 'your_enum.dart';
""";

  static String exceptionsBarrel() => """// export 'api.dart';
""";

  static String extensionsBarrel() => """// export 'format/format.dart';
""";

  static String interceptorsBarrel() => """// export 'request.dart';
// export 'response.dart';
""";

  static String modelsBarrel() => """// export 'request/request.dart';
// export 'response/response.dart';
""";

  static String providersBarrel() => """// export 'auth.dart';
""";

  static String repositoriesBarrel() => """// export 'auth.dart';
""";

  static String servicesBarrel() => """export 'local/local.dart';
""";

  static String localServicesBarrel() => """export 'cache.dart';
export 'error.dart';
""";

  static String localCacheDart() => """/// Minimal in-memory cache. Replace with get_storage / shared_preferences as needed.
class CacheService {
  CacheService._();

  static final _storage = <String, dynamic>{};

  static T? read<T>(String key) => _storage[key] as T?;

  static void write(String key, dynamic value) => _storage[key] = value;

  static void remove(String key) => _storage.remove(key);

  static void clear() => _storage.clear();
}
""";

  static String localErrorDart() => r"""class LocalError {
  const LocalError({required this.message, this.code});

  final String message;
  final int? code;

  @override
  String toString() => 'LocalError(message: $message, code: $code)';
}
""";

  // ─────────────────────────────────────────────
  // MODULES — fixed
  // ─────────────────────────────────────────────

  static String modulesBarrel() => """export 'dashboard/dashboard.dart';
export 'fatal_error/fatal_error.dart';
export 'home/home.dart';
export 'login/login.dart';
export 'splash/splash.dart';
""";

  // --- SPLASH ---

  static String splashBarrel() => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
""";

  static String splashBindings(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class SplashBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}
""";

  static String splashController(String pkg) => """import 'package:$pkg/app/routes/routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    await Get.offAllNamed<void>(AppPaths.login);
  }
}
""";

  static String splashScreen(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.primary,
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FlutterLogo(size: 80),
              SizedBox(height: 24),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      );
}
""";

  // --- LOGIN ---

  static String loginBarrel() => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
export 'widgets/widgets.dart';
""";

  static String loginBindings(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class LoginBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(LoginController.new);
  }
}
""";

  static String loginController(String pkg) => """import 'package:$pkg/app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    try {
      isLoading.value = true;
      // TODO: implement login logic
      await Get.offAllNamed<void>(AppPaths.home);
    } on Exception catch (e) {
      Get.snackbar('Hata', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
""";

  static String loginScreen(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const FlutterLogo(size: 72),
                    const SizedBox(height: 32),
                    Text(
                      'Hoş Geldiniz',
                      style: TextStyleConstants.heading1,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hesabınıza giriş yapın',
                      style: TextStyleConstants.body,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    AppTextField(
                      controller: controller.usernameController,
                      labelText: 'Kullanıcı Adı',
                      prefixIcon: const Icon(Icons.person_outline),
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Kullanıcı adı zorunlu' : null,
                    ),
                    const SizedBox(height: 16),
                    Obx(
                      () => AppTextField(
                        controller: controller.passwordController,
                        labelText: 'Şifre',
                        obscureText: !controller.isPasswordVisible.value,
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isPasswordVisible.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: controller.togglePasswordVisibility,
                        ),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Şifre zorunlu' : null,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Obx(
                      () => SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : controller.login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorConstants.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: controller.isLoading.value
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text(
                                  'Giriş Yap',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
""";

  static String loginWidgetsBarrel() => """export 'button.dart';
export 'textfield/textfield.dart';
""";

  static String loginButtonDart(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginButton extends GetView<LoginController> {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) => Obx(
        () => SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed:
                controller.isLoading.value ? null : controller.login,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstants.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: controller.isLoading.value
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                    'Giriş Yap',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
      );
}
""";

  static String loginTextfieldBarrel() => """export 'password.dart';
export 'username.dart';
""";

  static String loginUsernameTextFieldDart(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginUsernameTextField extends GetView<LoginController> {
  const LoginUsernameTextField({super.key});

  @override
  Widget build(BuildContext context) => AppTextField(
        controller: controller.usernameController,
        labelText: 'Kullanıcı Adı',
        prefixIcon: const Icon(Icons.person_outline),
        validator: (v) =>
            v == null || v.isEmpty ? 'Kullanıcı adı zorunlu' : null,
      );
}
""";

  static String loginPasswordTextFieldDart(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPasswordTextField extends GetView<LoginController> {
  const LoginPasswordTextField({super.key});

  @override
  Widget build(BuildContext context) => Obx(
        () => AppTextField(
          controller: controller.passwordController,
          labelText: 'Şifre',
          obscureText: !controller.isPasswordVisible.value,
          prefixIcon: const Icon(Icons.lock_outline),
          suffixIcon: IconButton(
            icon: Icon(
              controller.isPasswordVisible.value
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
            onPressed: controller.togglePasswordVisibility,
          ),
          validator: (v) =>
              v == null || v.isEmpty ? 'Şifre zorunlu' : null,
        ),
      );
}
""";

  // --- DASHBOARD ---

  static String dashboardBarrel() => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
export 'widgets/widgets.dart';
""";

  static String dashboardBindings(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class DashboardBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(DashboardController.new);
  }
}
""";

  static String dashboardController() => """import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Dashboard state goes here
}
""";

  static String dashboardScreen(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        appBar: AppBarWidget(
          context: context,
          titleWidget: const Text('Dashboard'),
        ),
        body: const Center(
          child: Text('Dashboard'),
        ),
      );
}
""";

  static String dashboardWidgetsBarrel() => """// export 'some_widget.dart';
""";

  // --- HOME ---

  static String homeBarrel() => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
export 'widgets/widgets.dart';
""";

  static String homeBindings(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
  }
}
""";

  static String homeController() => """import 'package:get/get.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;
  final username = 'Kullanıcı'.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    try {
      isLoading.value = true;
      // TODO: Fetch user info and home screen data
      await Future<void>.delayed(const Duration(milliseconds: 300));
    } on Exception catch (_) {
      // handle error
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() => _load();
}
""";

  static String homeScreen(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        appBar: AppBarWidget(
          context: context,
          titleWidget: const Text('Ana Sayfa'),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
          ],
        ),
        body: Obx(
          () => controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: ColorConstants.primary,
                  ),
                )
              : RefreshIndicator(
                  color: ColorConstants.primary,
                  onRefresh: controller.refresh,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildWelcomeCard(),
                      const SizedBox(height: 20),
                      const _QuickActionsGrid(),
                    ],
                  ),
                ),
        ),
      );

  Widget _buildWelcomeCard() => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: ColorConstants.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hoş geldiniz!',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  Obx(
                    () => Text(
                      controller.username.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid();

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hızlı İşlemler',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: ColorConstants.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: const [
              _ActionCard(
                icon: Icons.bar_chart_outlined,
                label: 'Raporlar',
                color: Color(0xFF1565C0),
              ),
              _ActionCard(
                icon: Icons.people_outline,
                label: 'Kullanıcılar',
                color: Color(0xFF2E7D32),
              ),
              _ActionCard(
                icon: Icons.settings_outlined,
                label: 'Ayarlar',
                color: Color(0xFF6A1B9A),
              ),
              _ActionCard(
                icon: Icons.help_outline,
                label: 'Destek',
                color: Color(0xFFE65100),
              ),
            ],
          ),
        ],
      );
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: ColorConstants.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: ColorConstants.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: ColorConstants.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
""";

  static String homeWidgetsBarrel() => """// export 'some_widget.dart';
""";

  // --- FATAL ERROR ---

  static String fatalErrorBarrel() => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
""";

  static String fatalErrorBindings(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class FatalErrorBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FatalErrorController>(FatalErrorController.new);
  }
}
""";

  static String fatalErrorController() => """import 'package:get/get.dart';

class FatalErrorController extends GetxController {
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    errorMessage.value =
        Get.arguments as String? ?? 'Beklenmeyen bir hata oluştu.';
  }
}
""";

  static String fatalErrorScreen(String pkg) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:$pkg/app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FatalErrorScreen extends GetView<FatalErrorController> {
  const FatalErrorScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline,
                    size: 80, color: Color(0xFFB71C1C)),
                const SizedBox(height: 24),
                Text(
                  'Bir Hata Oluştu',
                  style: TextStyleConstants.heading1,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Obx(
                  () => Text(
                    controller.errorMessage.value,
                    style: TextStyleConstants.body,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Get.offAllNamed<void>(AppPaths.login),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstants.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Giriş Sayfasına Dön'),
                ),
              ],
            ),
          ),
        ),
      );
}
""";

  // ─────────────────────────────────────────────
  // ROUTES
  // ─────────────────────────────────────────────

  static String routesBarrel() => """export 'app_pages.dart';
export 'app_paths.dart';
""";

  static String appPathsDart() => """abstract class AppPaths {
  AppPaths._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String dashboard = '/dashboard';
  static const String fatalError = '/fatal-error';
}
""";

  static String appPagesDart(String pkg) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:$pkg/app/routes/app_paths.dart';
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
""";

  // ─────────────────────────────────────────────
  // GENERIC MODULE (used by `getxarch module <name>`)
  // ─────────────────────────────────────────────

  static String moduleBarrel(String moduleName) => """export 'bindings.dart';
export 'controller.dart';
export 'screen.dart';
export 'widgets/widgets.dart';
""";

  static String moduleBindings(String pkg, String cls) => """import 'package:$pkg/app/modules/modules.dart';
import 'package:get/get.dart';

class ${cls}Bindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<${cls}Controller>(${cls}Controller.new);
  }
}
""";

  static String moduleController(String cls) => """import 'package:get/get.dart';

class ${cls}Controller extends GetxController {
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    try {
      isLoading.value = true;
      // TODO: load data
    } on Exception catch (_) {
      // handle error
    } finally {
      isLoading.value = false;
    }
  }
}
""";

  static String moduleScreen(String pkg, String cls) => """import 'package:$pkg/app/core/core.dart';
import 'package:$pkg/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ${cls}Screen extends GetView<${cls}Controller> {
  const ${cls}Screen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        appBar: AppBarWidget(
          context: context,
          titleWidget: const Text('$cls'),
        ),
        body: Obx(
          () => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : const Center(child: Text('$cls')),
        ),
      );
}
""";

  static String moduleWidgetsBarrel() => """// export 'some_widget.dart';
""";

  // ─────────────────────────────────────────────
  // HELPERS
  // ─────────────────────────────────────────────

  /// Converts snake_case or kebab-case to PascalCase.
  /// e.g. "customer_detail" → "CustomerDetail"
  static String toPascalCase(String name) {
    return name
        .split(RegExp(r'[_\-\s]+'))
        .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
        .join();
  }
}
