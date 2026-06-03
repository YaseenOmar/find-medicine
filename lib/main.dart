import 'dart:io';
import 'package:find_medicine/Controllers/auth_controller.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Controllers/style_controller.dart';
import 'package:find_medicine/internet_check_screen.dart';
import 'package:flutter/material.dart';
import 'package:find_medicine/Consts/theme_data.dart';
import 'package:find_medicine/Controllers/lang_controller.dart';
import 'package:find_medicine/Controllers/theme_controller.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:find_medicine/splash_screen.dart';
import 'package:find_medicine/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesController.instance.init();
  await ScreenUtil.ensureScreenSize();

  ///? Getx
  Get.put(ThemeController());
  Get.put(LangController());
  Get.put(CartController());
  Get.put(StyleController());
  Get.put(AuthController());
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetBuilder<LangController>(
          builder: (langController) {
            return ScreenUtilInit(
              designSize: const Size(402, 874),
              builder: (context, child) {
                return GestureDetector(
                  onTap: () {
                    /// Remove keyboard on touching anywhere on the screen.
                    FocusScopeNode currentFocus = FocusScope.of(context);

                    if (!currentFocus.hasPrimaryFocus) {
                      currentFocus.unfocus();
                      FocusManager.instance.primaryFocus?.unfocus();
                    }
                  },
                  child: GetMaterialApp(
                    title: 'find_medicine',
                    debugShowCheckedModeBanner: false,
                    theme: Styles.themeData(
                      isDarkTheme: false,
                      context: context,
                    ),
                    darkTheme: Styles.themeData(
                      isDarkTheme: true,
                      context: context,
                    ),
                    themeMode: themeController.isDarkTheme
                        ? ThemeMode.dark
                        : ThemeMode.light,
                    localizationsDelegates:
                        AppLocalizations.localizationsDelegates,
                    supportedLocales: const [Locale('ar'), Locale('en')],
                    locale: Locale(langController.lang),
                    home: const SplashScreen(),
                    builder: (context, child) {
                      return SafeArea(
                        top: false,
                        bottom: Platform.isAndroid,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned.fill(
                              child: Builder(
                                builder: (context) {
                                  AppTR.update(Localizations.localeOf(context));
                                  return child!;
                                },
                              ),
                            ),
                            if (!langController.connected) ...[
                              Positioned.fill(
                                child: const InternetCheckScreen(),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
// git init
// git add .
// git commit -m "****"
// git branch -M main
// git remote add origin https://github.com/trythiqah/Ibn-Hayyan-Pharmacy.git
// git push -u origin main