import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/general_extension.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderSummaryCard extends StatefulWidget {
  final bool expandable; // هل يسمح بالتمدد؟
  final bool initialExpanded; // الحالة الابتدائية
  const OrderSummaryCard({
    super.key,
    this.expandable = true, // 👈 خيار التمدد
    this.initialExpanded = true,
  });

  @override
  State<OrderSummaryCard> createState() => _OrderSummaryCardState();
}

class _OrderSummaryCardState extends State<OrderSummaryCard> {
  late bool isExpanded;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initialExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: isExpanded ? 180.h : 80.h,
          width: double.infinity,
          padding: EdgeInsets.only(
            bottom: 8.h,
            top: 10.h,
            left: 16.w,
            right: 16.w,
          ),
          decoration: BoxDecoration(
            color: Get.theme.primaryColor.changeOpacity(0.05),
            borderRadius: BorderRadius.circular(20.w),
            border: Border.all(color: AppColor.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTR.t.order_summary,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if (widget.expandable)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        size: 24.sp,
                        color: AppColor.primaryColor,
                      ),
                    ),
                ],
              ),

              5.height,

              if (isExpanded) ...[
                _row(AppTR.t.sub_total, '444'.appCurrency()),
                _row(AppTR.t.discount, "10.00".appCurrency()),
                _row(AppTR.t.shipping_charge, "00.00".appCurrency()),

                Spacer(),

                /// خط الفاتورة
                Row(
                  children: List.generate(
                    30,
                    (_) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 1.w),
                        child: Container(
                          height: 2,
                          color: AppColor.borderColor,
                        ),
                      ),
                    ),
                  ),
                ),

                10.height,
              ],

              _row(AppTR.t.total_amount, "54.18".appCurrency(), isTotal: true),
            ],
          ),
        ),

        if (isExpanded) ...[
          Positioned(
            top: 114.h,
            left: -20,
            child: CircleAvatar(radius: 18.r, backgroundColor: Colors.white),
          ),
          Positioned(
            top: 114.h,
            right: -20,
            child: CircleAvatar(radius: 18.r, backgroundColor: Colors.white),
          ),
        ],
      ],
    );
  }

  Widget _row(String title, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16.sp : 14.sp,
            fontWeight: FontWeight.w600,
            color: Get.theme.colorScheme.subTitle,
          ),
        ),
      ],
    );
  }
}
