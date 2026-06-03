import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin NavigatorHelper {
  static Future<dynamic> jump({
    required Widget Function() to,
    bool replace = false,
    bool replaceAll = false,
    //  bool requiresAuth = false,
  }) async {
    if (replaceAll) {
      //? To go to the next screen and cancel all previous routes
      //? (useful in shopping carts, polls, and tests)
      return await Get.offAll(to);
    } else {
      if (!replace) {
        //? Navigate to a new screen
        return await Get.to(to);
      } else {
        //? To go to the next screen and no option to go back to the previous screen
        //? (for use in SplashScreens, login screens, etc.)
        return await Get.off(to, preventDuplicates: false);
      }
    }
  }

  static Future<void> jumpBack({required Function() to}) async {
    await Get.offAll(() => to);
  }

  //? To close snackbars, dialogs, bottomsheets, or anything you would normally close
  //? with Navigator.pop(context);

  ///  Get.back();
}
