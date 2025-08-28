import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  RxBool isDark = false.obs;

  void changeTheme() {
    isDark.value != isDark.value;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
    update();
  }
}
