import 'package:mason/mason.dart';

void run(HookContext context) {
  // Pre-generation hook to validate inputs and show progress
  final packageName = context.vars['package_name'] as String;
  final outputDir = context.vars['output_dir'] as String;
  
  context.logger.info('🚀 Generating GetX project: $packageName');
  context.logger.info('📁 Output directory: $outputDir');
  
  // Validate package name format
  if (!RegExp(r'^[a-z_][a-z0-9_]*$').hasMatch(packageName)) {
    throw Exception('Invalid package name format. Use lowercase letters, numbers, and underscores only.');
  }
}
