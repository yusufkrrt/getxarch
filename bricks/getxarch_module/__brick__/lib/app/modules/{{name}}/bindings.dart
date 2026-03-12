import 'package:{{package_name}}/app/modules/modules.dart';
import 'package:get/get.dart';

class {{name.pascalCase()}}Bindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<{{name.pascalCase()}}Controller>({{name.pascalCase()}}Controller.new);
  }
}
