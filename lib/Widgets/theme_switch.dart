import 'package:find_medicine/Controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (controller) {
        return SwitchListTile(
          title: Text(
            'الوضع الليلي',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          value: controller.isDarkTheme,
          onChanged: (_) => controller.toggleTheme(),
        );
      },
    );
  }
}
