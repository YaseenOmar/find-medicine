import 'package:find_medicine/Controllers/lang_controller.dart';
import 'package:find_medicine/Controllers/theme_controller.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class IconViewAll extends StatelessWidget {
  final Function() onTap;
  const IconViewAll({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Get.find<ThemeController>();
    final color = themeProvider.isDarkTheme ? Colors.white : Colors.black;
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Text(
            AppTR.t.viewAll,
            style: TextStyle(
              color: color,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Icon(
            Get.find<LangController>().lang == 'ar'
                ? Icons.chevron_right
                : Icons.chevron_left,
            color: color,
          ),
        ],
      ),
    );
  }
}
