import 'package:mason/mason.dart';

void run(HookContext context) {
  // Post-generation hook to show success message and next steps
  final packageName = context.vars['package_name'] as String;
  
  context.logger.success('✅ GetX project generated successfully!');
  context.logger.info('📦 Package: $packageName');
  context.logger.info('');
  context.logger.info('🎯 Next steps:');
  context.logger.info('  1. cd {{output_dir}}');
  context.logger.info('  2. flutter pub get');
  context.logger.info('  3. flutter run');
  context.logger.info('');
  context.logger.info('🔧 Available commands:');
  context.logger.info('  • getxarch module <name> - Add new modules');
  context.logger.info('  • getxarch --help - Show all options');
}
