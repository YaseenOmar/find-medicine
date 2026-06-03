import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/general_extension.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/favorite_icon.dart';
import 'package:find_medicine/Widgets/quantity_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MedicineItem extends StatefulWidget {

  const MedicineItem({super.key});

  @override
  State<MedicineItem> createState() => _MedicineItemState();
}

class _MedicineItemState extends State<MedicineItem> {
  final Medicine medicine = Medicine(
    name: "Turmeric & Ginger Gummies",
    price: "108.00",
    imageUrl: testImage,
  );

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      builder: (cartController) {
        return Stack(
          children: [
            Container(
              width: 190.w,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.w),
                border: Border.all(color: AppColor.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FavoriteIcon(),

                      ///ToDo if (discountPercent > 0)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.secondaryColor.changeOpacity(0.2),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          "14% Off",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.height,
                  Center(
                    child: AppAssetHelper.cachedImage(
                      testImage,
                      height: 110.h,
                      width: 96.w,
                    ),
                  ),
                  6.height,
                  Text(
                    "Turmeric & Ginger Gummies",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),

                  6.height,
                  Row(
                    children: [
                      Text(
                        "108".appCurrency(),
                        style: TextStyle(
                          color: AppColor.secondaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                      ),
                      4.width,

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
            PositionedDirectional(
              bottom: 0,
              end: 0,
              child: QuantityActionButton(
                icon: Icons.add,

                onTap: () => cartController.addToCart(medicine),
              ),
            ),
          ],
        );
      }
    );
  }
}
