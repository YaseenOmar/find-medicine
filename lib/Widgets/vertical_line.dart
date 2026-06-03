import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerticalLine extends StatelessWidget {
  const VerticalLine({super.key});

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      width: 12.w,
      thickness: 1,
      color: AppColor.primaryColor.changeOpacity(0.15),
    );
  }
}
