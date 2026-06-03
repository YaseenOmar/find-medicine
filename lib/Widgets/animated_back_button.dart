import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:get/get.dart';
 import 'dart:ui';
class AnimatedBackButton extends StatelessWidget {
  const AnimatedBackButton({super.key});

  @override
  Widget build(BuildContext context) {


    return  GestureDetector(
      onTap: () => Get.back(),
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
          child: Container(
            padding: EdgeInsetsDirectional.only(
              end: 8.w,
              start: 4.w,
              top: 5.h,
              bottom: 5.h
            ),
            decoration: BoxDecoration(
              color: Colors.white.changeOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.changeOpacity(0.3), width: 1.5),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );


  }
}
