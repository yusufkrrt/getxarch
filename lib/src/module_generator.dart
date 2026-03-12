import 'dart:io';

import 'package:getxarch/src/templates.dart';

/// Generates a single new module and updates modules.dart barrel.
class ModuleGenerator {
  ModuleGenerator({
    required this.packageName,
    required this.moduleName,
    required this.outputDir,
  });

  final String packageName;
  final String moduleName;
  final String outputDir;

  Future<void> generate() async {
    final cls = T.toPascalCase(moduleName);
    final p = packageName;

    final files = <String, String>{
      'lib/app/modules/$moduleName/$moduleName.dart': T.moduleBarrel(moduleName),
      'lib/app/modules/$moduleName/bindings.dart': T.moduleBindings(p, cls),
      'lib/app/modules/$moduleName/controller.dart': T.moduleController(cls),
      'lib/app/modules/$moduleName/screen.dart': T.moduleScreen(p, cls),
      'lib/app/modules/$moduleName/widgets/widgets.dart': T.moduleWidgetsBarrel(),
    };

    var created = 0;
    var skipped = 0;

    for (final entry in files.entries) {
      final file = File('$outputDir/${entry.key}'.replaceAll('/', Platform.pathSeparator));
      if (file.existsSync()) {
        stdout.writeln('  ~ ${entry.key} (atlandı, zaten var)');
        skipped++;
        continue;
      }
      await file.parent.create(recursive: true);
      await file.writeAsString(entry.value);
      stdout.writeln('  + ${entry.key}');
      created++;
    }

    await _updateModulesBarrel(moduleName);
    await _updateAppPaths(moduleName);
    await _updateAppPages(cls, moduleName);

    stdout.writeln('');
    stdout.writeln('  $created dosya oluşturuldu${skipped > 0 ? ', $skipped atlandı' : ''}.');
  }

  /// Appends the export line to lib/app/modules/modules.dart if not already present.
  Future<void> _updateModulesBarrel(String name) async {
    final sep = Platform.pathSeparator;
    final barrelPath = '$outputDir${sep}lib${sep}app${sep}modules${sep}modules.dart';
    final barrelFile = File(barrelPath);

    if (!barrelFile.existsSync()) return;

    final exportLine = "export '$name/$name.dart';";
    final content = await barrelFile.readAsString();

    if (content.contains(exportLine)) return;

    await barrelFile.writeAsString('$content$exportLine\n');
    stdout.writeln('  ✎ lib/app/modules/modules.dart güncellendi');
  }

  /// Adds the path constant to lib/app/routes/app_paths.dart.
  Future<void> _updateAppPaths(String name) async {
    final sep = Platform.pathSeparator;
    final file = File(
      '$outputDir${sep}lib${sep}app${sep}routes${sep}app_paths.dart',
    );
    if (!file.existsSync()) {
      stdout.writeln('  ⚠ app_paths.dart bulunamadı, path eklenemedi.');
      return;
    }

    final routeName = name.replaceAll('_', '-');
    final newEntry = "  static const String $name = '/$routeName';";
    final content = await file.readAsString();

    if (content.contains(newEntry)) return;

    final updated =
        content.trimRight().replaceFirst(RegExp(r'\}$'), '$newEntry\n}');
    await file.writeAsString('$updated\n');
    stdout.writeln('  ✎ lib/app/routes/app_paths.dart güncellendi');
  }

  /// Adds a GetPage entry to lib/app/routes/app_pages.dart.
  Future<void> _updateAppPages(String cls, String name) async {
    final sep = Platform.pathSeparator;
    final file = File(
      '$outputDir${sep}lib${sep}app${sep}routes${sep}app_pages.dart',
    );
    if (!file.existsSync()) {
      stdout.writeln('  ⚠ app_pages.dart bulunamadı, route eklenemedi.');
      return;
    }

    final content = await file.readAsString();
    if (content.contains('AppPaths.$name')) return;

    final newPage = '    GetPage<void>(\n'
        '      name: AppPaths.$name,\n'
        '      page: ${cls}Screen.new,\n'
        '      binding: ${cls}Bindings(),\n'
        '    ),';

    final insertIdx = content.lastIndexOf('  ];');
    if (insertIdx == -1) {
      stdout.writeln('  ⚠ app_pages.dart routes listesi bulunamadı.');
      return;
    }

    final updated = content.substring(0, insertIdx) +
        newPage +
        '\n' +
        content.substring(insertIdx);
    await file.writeAsString(updated);
    stdout.writeln('  ✎ lib/app/routes/app_pages.dart güncellendi');
  }
}
