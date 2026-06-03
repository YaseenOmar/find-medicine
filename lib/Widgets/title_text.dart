import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TitleText extends StatelessWidget {
  final String title;
  final double fontSize;
  const TitleText({super.key, required this.title, this.fontSize =20});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: fontSize.sp,
        color: AppColor.textColor.changeOpacity(0.9),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
