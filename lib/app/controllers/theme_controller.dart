import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _storage = GetStorage();
  final _themeKey = 'theme_mode';
  
  Rx<ThemeMode> themeMode = ThemeMode.system.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }
  
  void loadTheme() {
    final savedTheme = _storage.read(_themeKey);
    if (savedTheme != null) {
      themeMode.value = ThemeMode.values[savedTheme];
    }
  }
  
  Future<void> changeTheme(ThemeMode newTheme) async {
    themeMode.value = newTheme;
    await _storage.write(_themeKey, newTheme.index);
  }
  
  void toggleTheme() {
    final isDark = Get.isDarkMode;
    changeTheme(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}