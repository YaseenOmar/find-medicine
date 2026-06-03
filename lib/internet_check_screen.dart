import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class InternetCheckScreen extends StatefulWidget {
  const InternetCheckScreen({super.key});

  @override
  State<InternetCheckScreen> createState() => _InternetCheckScreenState();
}

class _InternetCheckScreenState extends State<InternetCheckScreen> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(Assets.lottieNoConnection, height: 200.h),
              Text(
                AppTR.t.no_internet_connection,
                style: TextStyle(fontSize: 24.sp),
              ),
              24.height,
              CustomElevatedButton(
                onPressed: () async {
                  setState(() => _loading = true);
                  await Future.delayed(const Duration(seconds: 1));
                  setState(() => _loading = false);
                },
                isLoading: _loading,
                buttonName: AppTR.t.retry,
                width: 120.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
