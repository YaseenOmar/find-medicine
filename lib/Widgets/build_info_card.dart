import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildInfoCard extends StatelessWidget {
  final String title;
  final Widget child;
  const BuildInfoCard({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.borderColor),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleText(title: title),
          12.height,
          child,
        ],
      ),
    );
  }
}
