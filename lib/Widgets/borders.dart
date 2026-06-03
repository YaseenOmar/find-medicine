import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Consts/app_color.dart';

OutlineInputBorder buildOutlineInputBorder({
  Color color = AppColor.borderColor,
}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: color, width: 0.5),
    gapPadding: 0,
  );
}
