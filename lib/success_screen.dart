import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class SuccessScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonName;
  final Function()? onPressed;
  final Widget? page;

  const SuccessScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonName,
    this.onPressed,
    this.page,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  Assets.lottieMedicalShield,
                  width: 130.w,
                  height: 130.h,
                ),
                16.height,

                Text(
                  title,
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                    height: 1.0,
                  ),
                ),

                12.height,

                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    height: 1.0,
                  ),
                ),
                32.height,
                CustomElevatedButton(
                  buttonName: buttonName,
                  width: 180.w,
                  onPressed: () {
                    if (page != null) {
                      NavigatorHelper.jump(to: () => page!, replace: true);
                    } else if (onPressed != null) {
                      onPressed!();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
