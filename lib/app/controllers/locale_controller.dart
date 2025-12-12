import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  final _storage = GetStorage();
  final _localeKey = 'selected_locale';
  
  Rx<Locale> currentLocale = const Locale('en', 'US').obs;
  
  final List<Map<String, dynamic>> languages = [
    {
      'code': 'en_US',
      'name': 'English',
      'locale': const Locale('en', 'US'),
      'flag': '🇺🇸'
    },
    {
      'code': 'es_ES',
      'name': 'Español',
      'locale': const Locale('es', 'ES'),
      'flag': '🇪🇸'
    },
    {
      'code': 'fr_FR',
      'name': 'Français',
      'locale': const Locale('fr', 'FR'),
      'flag': '🇫🇷'
    },
    {
      'code': 'hi_IN',
      'name': 'हिंदी',
      'locale': const Locale('hi', 'IN'),
      'flag': '🇮🇳'
    },
  ];
  
  @override
  void onInit() {
    super.onInit();
    loadSavedLocale();
  }
  
  void loadSavedLocale() {
    final savedCode = _storage.read(_localeKey);
    if (savedCode != null) {
      final language = languages.firstWhere(
        (lang) => lang['code'] == savedCode,
        orElse: () => languages[0]
      );
      currentLocale.value = language['locale'];
      Get.updateLocale(language['locale']);
    }
  }
  
  Future<void> changeLocale(Locale newLocale) async {
    currentLocale.value = newLocale;
    final language = languages.firstWhere(
      (lang) => lang['locale'] == newLocale
    );
    await _storage.write(_localeKey, language['code']);
    Get.updateLocale(newLocale);
  }
  
  String getCurrentLanguageName() {
    try {
      final language = languages.firstWhere(
        (lang) => lang['locale'] == currentLocale.value
      );
      return language['name'];
    } catch (e) {
      return 'English';
    }
  }
}