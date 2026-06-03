import 'package:find_medicine/Consts/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuantityActionButton extends StatelessWidget {
  final IconData icon;
  final Function() onTap;
  const QuantityActionButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.h,

        decoration: BoxDecoration(
            color: AppColor.primaryColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(15.r),
            bottomLeft: Radius.circular(20.r),
          ),
        ),
        child: Icon(icon,color:Colors.white , size: 24.sp),
      ),
    );
  }
}
