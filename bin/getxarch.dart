import 'dart:io';

import 'package:args/args.dart';
import 'package:getxarch/src/generator.dart';
import 'package:getxarch/src/module_generator.dart';
import 'package:yaml/yaml.dart';

const _version = '0.0.1';
const _banner = '''
╔═══════════════════════════════════════╗
║        GetX Architecture CLI          ║
║          - CREATED BY YUSUF -         ║
║               v$_version                  ║
║             MERHABALAR !              ║
╚═══════════════════════════════════════╝
''';

Future<void> main(List<String> args) async {
  // ── top-level commands ──────────────────────────
  if (args.isNotEmpty && args.first == 'module') {
    await _runModule(args.skip(1).toList());
    return;
  }

  await _runInit(args);
}

// ─────────────────────────────────────────────────
// INIT  –  getxarch  /  getxarch init
// ─────────────────────────────────────────────────

Future<void> _runInit(List<String> args) async {
  final parser = ArgParser()
    ..addOption(
      'name',
      abbr: 'n',
      help: 'Package adı (varsayılan: pubspec.yaml\'dan okunur)',
    )
    ..addOption(
      'output',
      abbr: 'o',
      defaultsTo: '.',
      help: 'Çıktı klasörü (varsayılan: mevcut klasör)',
    )
    ..addFlag('help', abbr: 'h', negatable: false, help: 'Yardım göster')
    ..addFlag('version', abbr: 'v', negatable: false, help: 'Versiyon göster');

  late ArgResults results;
  try {
    results = parser.parse(args);
  } on FormatException catch (e) {
    stderr.writeln('Hata: ${e.message}');
    stderr.writeln(_initUsage(parser));
    exit(1);
  }

  if (results['version'] as bool) {
    stdout.writeln('getxarch $_version');
    return;
  }

  if (results['help'] as bool) {
    stdout.writeln(_initUsage(parser));
    return;
  }

  final outputDir = Directory(results['output'] as String).absolute.path;

  String? packageName = results['name'] as String?;
  if (packageName == null || packageName.isEmpty) {
    packageName = _readPackageName(outputDir);
  }

  if (packageName == null || packageName.isEmpty) {
    stderr.writeln(
      'Hata: Package adı bulunamadı.\n'
      '  • --name <isim> ile belirtin\n'
      '  • Veya pubspec.yaml içindeki projenin içinde çalıştırın.',
    );
    exit(1);
  }

  stdout.writeln(_banner);
  stdout.writeln('  Komut  : init');
  stdout.writeln('  Package: $packageName');
  stdout.writeln('  Klasör : $outputDir');
  stdout.writeln('');

  final generator = ProjectGenerator(
    packageName: packageName,
    outputDir: outputDir,
  );
  await generator.generate();
}

// ─────────────────────────────────────────────────
// MODULE  –  getxarch module <name>
// ─────────────────────────────────────────────────

Future<void> _runModule(List<String> args) async {
  final parser = ArgParser()
    ..addOption(
      'output',
      abbr: 'o',
      defaultsTo: '.',
      help: 'Proje kök klasörü (varsayılan: mevcut klasör)',
    )
    ..addFlag('help', abbr: 'h', negatable: false, help: 'Yardım göster');

  late ArgResults results;
  try {
    results = parser.parse(args);
  } on FormatException catch (e) {
    stderr.writeln('Hata: ${e.message}');
    stderr.writeln(_moduleUsage(parser));
    exit(1);
  }

  if (results['help'] as bool) {
    stdout.writeln(_moduleUsage(parser));
    return;
  }

  if (results.rest.isEmpty) {
    stderr.writeln('Hata: Modül adı gerekli.\n  Örnek: getxarch module customer');
    exit(1);
  }

  final moduleName = results.rest.first.toLowerCase();
  final outputDir = Directory(results['output'] as String).absolute.path;

  final packageName = _readPackageName(outputDir);
  if (packageName == null) {
    stderr.writeln(
      'Hata: pubspec.yaml bulunamadı. Proje kök klasöründe çalıştırın.',
    );
    exit(1);
  }

  stdout.writeln(_banner);
  stdout.writeln('  Komut  : module');
  stdout.writeln('  Modül  : $moduleName');
  stdout.writeln('  Package: $packageName');
  stdout.writeln('  Klasör : $outputDir');
  stdout.writeln('');

  final generator = ModuleGenerator(
    packageName: packageName,
    moduleName: moduleName,
    outputDir: outputDir,
  );
  await generator.generate();
}

// ─────────────────────────────────────────────────
// HELPERS
// ─────────────────────────────────────────────────

String? _readPackageName(String dir) {
  final file = File('${dir}${Platform.pathSeparator}pubspec.yaml');
  if (!file.existsSync()) return null;
  try {
    final yaml = loadYaml(file.readAsStringSync()) as YamlMap;
    return yaml['name'] as String?;
  } catch (_) {
    return null;
  }
}

String _initUsage(ArgParser parser) => '''
Kullanım: getxarch [seçenekler]
           getxarch init [seçenekler]

Flutter projenize hazır bir GetX mimarisi iskelet yapısı oluşturur.

Otomatik olarak oluşturulan yapı:
  lib/main.dart          – Uygulama giriş noktası (hata yönetimi dahil)
  lib/app/app.dart       – GetMaterialApp (tema, route ve geçiş yapılandırması)
  lib/app/di.dart        – Global bağımlılık enjeksiyonu
  lib/app/core/          – Tema, sabitler, yardımcılar, ortak widget'lar
  lib/app/data/          – Servisler, modeller, repository'ler, provider'lar
  lib/app/modules/       – splash • login • home • dashboard • fatal_error
  lib/app/routes/        – AppPaths ve AppPages (route tanımları)

Seçenekler:
${parser.usage}

Örnekler:
  getxarch                          # mevcut klasörde oluştur
  getxarch --output ./my_app        # belirtilen klasörde oluştur
  getxarch --name my_app_package    # package adını zorla
''';

String _moduleUsage(ArgParser parser) => '''
Kullanım: getxarch module <modül_adı> [seçenekler]

Belirtilen isimde yeni bir GetX modülü oluşturur.

Oluşturulan dosyalar:
  bindings.dart    – GetX Bindings sınıfı (controller kaydı)
  controller.dart  – GetxController (yüklenebilir durum ve refresh desteği)
  screen.dart      – GetView ekranı (yükleniyor durumu dahil)
  widgets/         – Modüle özel widget barrel'ı

Otomatik güncellenen dosyalar:
  modules.dart     – Yeni modül export satırı eklenir
  app_paths.dart   – Route sabit tanımı eklenir
  app_pages.dart   – GetPage girişi eklenir

Seçenekler:
${parser.usage}

Örnekler:
  getxarch module profile
  getxarch module order_detail
  getxarch module settings
''';
