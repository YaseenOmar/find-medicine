import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';

class FavoriteIcon extends StatelessWidget {
  const FavoriteIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
        child: Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white.changeOpacity(0.2),//    color: _favorite ? Colors.red.shade100 : Colors.grey.shade200,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.changeOpacity(0.3), width: 1.5), // إضافة إطار خفيف يعزز التأثير
          ),

          child: Icon(
            Icons
                .favorite_border, //_favorite ? Icons.favorite : Icons.favorite_border,
            color: Colors
                .red, //  color: _favorite ? Colors.red : Colors.grey.shade600,
            size: 26.sp,
          ),
        ),
      ),
    );
  }
}
