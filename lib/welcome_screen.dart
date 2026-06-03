import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/Views/Auth/signup_screen.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkTheme ? Colors.white : AppColor.textColor;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppStyles.warmPrimaryGradient()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            60.height,

            SizedBox(
              height: 0.45.sh,
              width: double.maxFinite,
              child: Image.asset(Assets.imagesWelcome, fit: BoxFit.contain),
            ),

            32.height,

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                AppTR.t.welcome_find_medicine,
                style: TextStyle(
                  color: textColor,
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  height: 1.2,
                  shadows: [
                    Shadow(
                      offset: const Offset(0, 3),
                      blurRadius: 6,
                      color: Colors.black.changeOpacity(0.15),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            20.height,

            Text(
              AppTR.t.welcome_description,
              style: TextStyle(
                color: textColor.changeOpacity(0.7),
                fontSize: 16.sp,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),

            CustomElevatedButton(
              buttonName: AppTR.t.create_account,
              width: 330.w,
              height: 54.h,
              radius: 30.r,
              backgroundColor: AppColor.secondaryColor,
              borderSide: AppColor.secondaryColor,
              onPressed: () => NavigatorHelper.jump(
                to: () => const SignupScreen(),
                replace: true,
              ),
            ),

            24.height,

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: textColor.changeOpacity(0.8),
                  fontSize: 15.sp,
                ),
                children: [
                  TextSpan(text: AppTR.t.already_have_account),
                  TextSpan(
                    text: " ${AppTR.t.login}",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        NavigatorHelper.jump(
                          to: () => const LoginScreen(),
                          replace: true,
                        );
                      },
                  ),
                ],
              ),
            ),
            60.height,
          ],
        ),
      ),
    );
  }
}
