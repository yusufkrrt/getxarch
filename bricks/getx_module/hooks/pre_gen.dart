import 'package:mason/mason.dart';

void run(HookContext context) {
  final moduleName = context.vars['module_name'] as String;
  final packageName = context.vars['package_name'] as String;
  final outputDir = context.vars['output_dir'] as String;
  
  context.logger.info('🧱 Generating GetX module: $moduleName');
  context.logger.info('📦 Package: $packageName');
  context.logger.info('📁 Output: $outputDir');
  
  // Validate module name format
  if (!RegExp(r'^[a-z_][a-z0-9_]*$').hasMatch(moduleName)) {
    throw Exception('Invalid module name format. Use lowercase letters, numbers, and underscores only.');
  }
  
  // Convert snake_case to PascalCase for class names
  final className = moduleName.split('_').map((word) => 
    word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : ''
  ).join('');
  
  context.vars['class_name'] = className;
}
