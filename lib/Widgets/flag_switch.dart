import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FlagSwitch extends StatelessWidget {
  final bool value;
  final Function(bool value) onToggle;
  final String leftFlag; // علم اللغة العربية (الدائرة)
  final String rightFlag; // علم EN (الدائرة)
  final String leftLabel; // النص الذي يظهر عند AR
  final String rightLabel; // النص الذي يظهر عند EN

  const FlagSwitch({
    super.key,
    required this.value,
    required this.onToggle,
    required this.leftFlag,
    required this.rightFlag,
    required this.leftLabel,
    required this.rightLabel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onToggle(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 61.w,
        height: 32.h,
        padding: EdgeInsetsDirectional.only(start: 10.w, end: 6.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.w),
          color: AppColor.primaryColor.changeOpacity(0.5),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: CircleAvatar(
                radius: 12.r,
                backgroundColor: Colors.white,
                child: Image.asset(
                  value ? rightFlag : leftFlag,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Align(
              alignment: value ? Alignment.centerLeft : Alignment.centerRight,
              child: Text(
                value ? leftLabel : rightLabel,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
