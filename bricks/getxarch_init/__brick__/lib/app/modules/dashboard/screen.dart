import 'package:{{package_name}}/app/core/core.dart';
import 'package:{{package_name}}/app/modules/modules.dart';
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
