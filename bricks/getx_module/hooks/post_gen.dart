import 'package:mason/mason.dart';

void run(HookContext context) {
  final moduleName = context.vars['module_name'] as String;
  final className = context.vars['class_name'] as String;
  
  context.logger.success('✅ GetX module generated successfully!');
  context.logger.info('📦 Module: $moduleName ($className)');
  context.logger.info('');
  context.logger.info('🔧 Generated files:');
  context.logger.info('  • lib/app/modules/$moduleName/bindings.dart');
  context.logger.info('  • lib/app/modules/$moduleName/controller.dart');
  context.logger.info('  • lib/app/modules/$moduleName/screen.dart');
  context.logger.info('  • lib/app/modules/$moduleName/widgets/widgets.dart');
  context.logger.info('');
  context.logger.info('🎯 Next steps:');
  context.logger.info('  1. Update lib/app/modules/modules.dart');
  context.logger.info('  2. Update lib/app/routes/app_paths.dart');
  context.logger.info('  3. Update lib/app/routes/app_pages.dart');
  context.logger.info('  4. Implement your business logic');
}
