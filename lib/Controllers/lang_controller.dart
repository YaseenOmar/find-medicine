import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';

class LangController extends GetxController {
  final SharedPreferencesController _storage =
      SharedPreferencesController.instance;

  late final StreamSubscription _connectionSub;

  String _lang = 'ar';
  bool _connected = true;

  String get lang => _lang;
  bool get connected => _connected;

  @override
  void onInit() {
    super.onInit();

    /// 1️⃣ تحميل اللغة المحفوظة
    _lang = _storage.language;

    /// 2️⃣ تطبيق اللغة مباشرة على GetX والترجمة المخصصة
    final locale = Locale(_lang);
    Get.updateLocale(locale);
    AppTR.update(locale);

    /// 3️⃣ مراقبة الاتصال بالإنترنت
    _listenToConnection();
  }

  /// 🌍 تغيير اللغة
  Future<void> setLanguage(String language) async {
    if (_lang == language) return;

    _lang = language;
    await _storage.setLanguage(language);

    final locale = Locale(language);
    Get.updateLocale(locale);
    AppTR.update(locale);

    update(); // لتحديث GetBuilder<LangController>
  }

  /// 🌐 مراقبة حالة الإنترنت
  void _listenToConnection() {
    _connectionSub = Connectivity().onConnectivityChanged.listen((results) {
      final hasConnection = !results.contains(ConnectivityResult.none);

      if (_connected != hasConnection) {
        _connected = hasConnection;
        update();
      }
    });
  }

  @override
  void onClose() {
    _connectionSub.cancel();
    super.onClose();
  }
}
