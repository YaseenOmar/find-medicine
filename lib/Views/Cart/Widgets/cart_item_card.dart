import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/general_extension.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/quantity_counter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CartItemCard extends StatelessWidget {
  final Medicine item;
  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      builder: (cartController) {
        return Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(color: AppColor.borderColor),
              ),
              child: Row(
                children: [
                  AppAssetHelper.cachedDecorationImage(
                    item.imageUrl,
                    width: 110.w,
                    height: 115.h,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  8.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        6.height,
                        Row(
                          children: [
                            Text(
                              item.price.appCurrency(),
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 14.sp,
                              ),
                            ),
                            6.width,

                            ///ToDo if (oldPrice > price)
                            Text(
                              "10".appCurrency(),
                              style: TextStyle(
                                decoration: TextDecoration.lineThrough,
                                color: Get.theme.colorScheme.subTitle,
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              bottom: 0,
              end: 0,
              child: QuantityCounter(
                quantity: item.quantity,
                onIncrement: () {
                  cartController.incrementItem(item);
                },
                onDecrement: () {
                  cartController.decrementItem(item);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
