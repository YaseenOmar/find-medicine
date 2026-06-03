import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

mixin SnackBarHelper {
  static void showSnackBar({
    required String? message,
    bool? error,
    Duration duration = const Duration(seconds: 3),
  }) {
    final bool e = error ?? false;

    Get.snackbar(
      e ? 'Error' : 'Success',
      message ?? '',
      snackPosition: SnackPosition.TOP,
      duration: duration,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
      backgroundColor: e ? Colors.red : Colors.green,
      colorText: Colors.white,
      borderRadius: 12.r,
      icon: Icon(
        e ? Icons.error_outline : Icons.check_circle_outline,
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
    );
  }
}
