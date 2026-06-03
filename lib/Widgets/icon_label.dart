import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class IconLabel extends StatelessWidget {
  final IconData icon;
  final String label;
  const IconLabel({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: AppColor.containerColorLight,
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          /// Icon
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.changeOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
          ),

          2.width,

          Text(
            label,
            style: TextStyle(fontSize: 14.sp,
                color: AppColor.textColor,
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
