import 'package:flutter/material.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/features/master/domain/entity/bottom_nav_entity.dart';
import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';
import 'package:lingo_keep/features/master/domain/usecases/get_master_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/master/params/master_params.dart';

class MasterController extends GetxController with StateMixin {
  /// ----- Constructor -----
  MasterController(this._getMasterUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetMasterUseCase _getMasterUseCase;

  /// ----- Variables -----
  MasterEntity masterEntity = const MasterEntity();
  final RxInt selectedIndex = RxInt(0);
  final List<BottomNavEntity> items = [
    BottomNavEntity(
      title: Get.context!.translate.words,
      icon: Icons.assignment_outlined,
      activeIcon: Icons.assignment,
      onTap: () => Get.rootDelegate.toNamed(Routes.wordsPage),
    ),
    BottomNavEntity(
      title: Get.context!.translate.review,
      icon: Icons.history,
      activeIcon: Icons.history,
      onTap: () => Get.rootDelegate.toNamed(Routes.reviewPage),
    ),
    BottomNavEntity(
      title: Get.context!.translate.quiz,
      icon: Icons.fact_check_outlined,
      activeIcon: Icons.fact_check,
      onTap: () => Get.rootDelegate.toNamed(Routes.historyQuizPage),
    ),
  ];

  MasterParams masterParams = MasterParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getMasterStatus = Rx(const BaseInit());

  /// ------ Functions ------
  void changeIndex(int index){
    selectedIndex.value = index;
    items[index].onTap?.call();
  }

  /// ------ Api Calls ------
  Future<void> getMaster() async {
    change('', status: RxStatus.loading());
    await _getMasterUseCase(masterParams).then(
      (value) => value.fold(
        (data) {
          masterEntity = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
