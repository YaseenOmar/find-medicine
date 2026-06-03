import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BuildInfoRow extends StatelessWidget {
  final String title,  value;
  const BuildInfoRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(      color: Get.theme.colorScheme.subTitle, fontSize: 14.sp)),
        Text(value, style: TextStyle(color: AppColor.textColor, fontWeight: FontWeight.bold, fontSize: 15.sp)),
      ],
    );
  }
}
