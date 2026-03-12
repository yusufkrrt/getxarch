import 'package:{{package_name}}/app/core/core.dart';
import 'package:{{package_name}}/app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class {{name.pascalCase()}}Screen extends GetView<{{name.pascalCase()}}Controller> {
  const {{name.pascalCase()}}Screen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ColorConstants.backgroundColor,
        appBar: AppBarWidget(
          context: context,
          titleWidget: const Text('{{name.pascalCase()}}'),
        ),
        body: Obx(
          () => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : const Center(child: Text('{{name.pascalCase()}}')),
        ),
      );
}
