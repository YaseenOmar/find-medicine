import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

mixin DialogHelper {
  static void showCustomDialog({
    required Widget content,
    String? title,
    String? confirmText, // نص زر التأكيد
    Color confirmColor = Colors.red, // اللون الافتراضي للتأكيد
    double? confirmWidth,
    double? confirmHeight,
    bool showCancel = true, // لتحديد إذا نعرض زر التراجع
    Duration? autoDismissDuration,
    bool isDismissible = false,
    required Future<void> Function()
    onConfirm, // الدالة المراد تنفيذها عند التأكيد
  }) {
    final Widget confirmButtonWidget = CustomElevatedButton(
      buttonName: confirmText ?? AppTR.t.confirm,
      backgroundColor: confirmColor,
      borderSide: confirmColor,
      width: confirmWidth ?? 60.w,
      height: confirmHeight ?? 40.h,
      radius: 24.sp,
      onPressed: () async => await onConfirm(),
    );

    // زر التراجع الثابت
    final Widget cancelButtonWidget = showCancel
        ? TextButton(
            onPressed: () => Get.back(),
            child: Text(
              AppTR.t.undo,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          )
        : SizedBox.shrink();

    // التحقق من الإغلاق التلقائي
    if (autoDismissDuration != null) {
      Future.delayed(autoDismissDuration, () {
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
      });
    }

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title != null)
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              content,
              // عرض الأزرار
              Padding(
                padding: EdgeInsets.only(top: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (showCancel) cancelButtonWidget,
                    if (showCancel) 8.width,
                    confirmButtonWidget,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: isDismissible,
    );
  }
}
