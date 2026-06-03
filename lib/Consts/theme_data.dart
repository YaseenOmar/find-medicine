import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/lang_controller.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Styles {
  static ThemeData themeData({
    required bool isDarkTheme,
    required BuildContext context,
  }) {
    var langProvider = Get.find<LangController>();
    final lang = langProvider.lang;

    /// الخطوط حسب اللغة
    final fontFamily = lang == 'ar' ? 'GraphicArabic' : 'MomoTrustSans';

    /// ألوان الثيم
    final ColorScheme colorScheme = ColorScheme(
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      primary: AppColor.primaryColor,
      onPrimary: Colors.white,
      secondary: AppColor.primaryColor,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: isDarkTheme
          ? AppColor.darkScaffoldColor
          : AppColor.lightScaffoldColor,
      onSurface: isDarkTheme ? Colors.white : Colors.black,
      tertiary: AppColor.borderColor,
      onTertiary: isDarkTheme ? Colors.white : Colors.black,
      surfaceContainerHighest: isDarkTheme
          ? const Color(0xFF2B2B2B)
          : const Color(0xFFF7F7F7),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      brightness: colorScheme.brightness,

      /// 🔹 النصوص (مهم جدًا)
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: colorScheme.onSurface),
        bodyMedium: TextStyle(color: colorScheme.onSurface),
        bodySmall: TextStyle(color: colorScheme.onSurface.changeOpacity(0.7)),

        titleLarge: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),

      /// AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 18.sp,
          fontFamily: fontFamily,
        ),
      ),

      /// أيقونات
      iconTheme: IconThemeData(color: colorScheme.onSurface),

      /// الكارد
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerHighest,
        shadowColor: Colors.black.changeOpacity(0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),

      /// Divider
      dividerColor: colorScheme.tertiary.changeOpacity(0.3),
    );
  }
}
