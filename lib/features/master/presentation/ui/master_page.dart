import 'package:flutter/material.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/widgets/bottom_navigation/my_bottom_nav.dart';
import 'package:lingo_keep/features/master/presentation/controller/master_controller.dart';
import 'package:get/get.dart';

class MasterPage extends GetView<MasterController> {
  const MasterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () => MyBottomNav(
          items: controller.items,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
        ),
      ),
      body: GetRouterOutlet(
        initialRoute: Routes.wordsPage,
        anchorRoute: Routes.masterPage,
        delegate: Get.rootDelegate,
      ),
    );
  }
}
