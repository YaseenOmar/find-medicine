import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'quantity_action_button.dart';

class QuantityCounter extends StatefulWidget {
  final int quantity;
  final VoidCallback onIncrement; // دالة عند الضغط على +
  final VoidCallback onDecrement; // دالة عند الضغط على -

  const QuantityCounter({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  State<QuantityCounter> createState() => _QuantityCounterState();
}

class _QuantityCounterState extends State<QuantityCounter> {



  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // زر النقص
        QuantityActionButton(
          onTap: widget.onDecrement,
          icon: Icons.remove,
        ),

        6.width,

        // الرقم
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: Get.theme.primaryColor.changeOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
           "${widget.quantity}",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
              color: AppColor.primaryColor
            ),
          ),
        ),

       6.width,

        // زر الزيادة
        QuantityActionButton(
            onTap: widget.onIncrement,
            icon: Icons.add),
      ],
    );
  }
}
