import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/locale_controller.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocaleController>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text('select_language'.tr),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: localeController.languages.length,
        itemBuilder: (context, index) {
          final language = localeController.languages[index];
          final isSelected = localeController.currentLocale.value == language['locale'];
          
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: isSelected 
                // ignore: deprecated_member_use
                ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                : Theme.of(context).cardColor,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isSelected 
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey[200],
                child: Text(
                  language['flag'],
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              title: Text(
                language['name'],
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              trailing: isSelected
                  ? Icon(Icons.check_circle,
                      color: Theme.of(context).colorScheme.primary)
                  : null,
              onTap: () async {
                await localeController.changeLocale(language['locale']);
                Get.back();
              },
            ),
          );
        },
      ),
    );
  }
}