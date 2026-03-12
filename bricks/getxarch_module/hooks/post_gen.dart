import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final name = context.vars['name'] as String;
  final routeName = name.replaceAll('_', '-');
  final cls = name
      .split(RegExp(r'[_\-\s]+'))
      .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
      .join();

  final progress = context.logger.progress('Route dosyaları güncelleniyor...');

  try {
    await _updateModulesBarrel(name);
    await _updateAppPaths(name, routeName);
    await _updateAppPages(name, cls);
    progress.complete('Route dosyaları güncellendi.');
  } catch (e) {
    progress.fail('Güncelleme başarısız: $e');
  }
}

Future<void> _updateModulesBarrel(String name) async {
  final file = File('lib/app/modules/modules.dart');
  if (!file.existsSync()) return;
  final exportLine = "export '$name/$name.dart';";
  final content = await file.readAsString();
  if (content.contains(exportLine)) return;
  await file.writeAsString('$content$exportLine\n');
}

Future<void> _updateAppPaths(String name, String routeName) async {
  final file = File('lib/app/routes/app_paths.dart');
  if (!file.existsSync()) return;
  final newEntry = "  static const String $name = '/$routeName';";
  final content = await file.readAsString();
  if (content.contains(newEntry)) return;
  final updated =
      content.trimRight().replaceFirst(RegExp(r'\}$'), '$newEntry\n}');
  await file.writeAsString('$updated\n');
}

Future<void> _updateAppPages(String name, String cls) async {
  final file = File('lib/app/routes/app_pages.dart');
  if (!file.existsSync()) return;
  final content = await file.readAsString();
  if (content.contains('AppPaths.$name')) return;
  final newPage = '    GetPage<void>(\n'
      '      name: AppPaths.$name,\n'
      '      page: ${cls}Screen.new,\n'
      '      binding: ${cls}Bindings(),\n'
      '    ),';
  final insertIdx = content.lastIndexOf('  ];');
  if (insertIdx == -1) return;
  final updated =
      content.substring(0, insertIdx) + newPage + '\n' + content.substring(insertIdx);
  await file.writeAsString(updated);
}
