import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/general_extension.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/animated_back_button.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/expandable_text_with_divider.dart';
import 'package:find_medicine/Widgets/favorite_icon.dart';
import 'package:find_medicine/Widgets/icon_label.dart';
import 'package:find_medicine/Widgets/quantity_counter.dart';
import 'package:find_medicine/Widgets/rating_stars.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final Medicine medicine = Medicine(
    name: "Turmeric & Ginger Gummies",
    price: "108.00",
    imageUrl: testImage, // استخدم الرابط الفعلي للصورة
  );

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      builder: (cartController) {
        return Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: Get.height * 0.40,
                decoration: BoxDecoration(
                  gradient:  AppStyles.warmPrimaryGradient(),
                  borderRadius: BorderRadius.circular(14.r),
                ),

                child: Column(
                  children: [
                    24.height,
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [AnimatedBackButton(), FavoriteIcon()],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Swiper(
                          itemCount: medicineImages.length,
                          autoplay: true,
                          pagination: const SwiperPagination(),
                          itemBuilder: (context, index) =>
                              AppAssetHelper.cachedDecorationImage(
                                medicineImages[index],
                                width: double.infinity,
                                height: double.infinity,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        16.height,
                        Text(
                          "Adaferin gel for a medication acne and active acne.",

                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.textColor,
                          ),
                        ),
                        8.height,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RatingStars(
                              rating: double.tryParse("3.5") ?? 0,
                              totalReviews: 200,
                            ),
                            QuantityCounter(
                              quantity: medicine.quantity,
                              onIncrement: () {
                                cartController.incrementItem(medicine);
                              },
                              onDecrement: () {
                                cartController.decrementItem(medicine);
                              },
                            ),
                          ],
                        ),

                        8.height,
                        TitleText(title: AppTR.t.description),

                        4.height,
                        ExpandableTextWithDivider(
                          text:
                              "Adaferin Gel is a medication used in the treatment of mild to moderate acne. It prevents the formation of small pimples, blackheads and whiteheads on the skin. It reduces excessive oil production of the skin and reduces inflammation or cleans the blocked pores. Adaferin Gel is a medication used in the treatment of mild to moderate acne. It prevents the formation of small pimples, blackheads and whiteheads on the skin. It reduces excessive oil production of the skin and reduces inflammation or cleans the blocked pores. Adaferin Gel is a medication used in the treatment of mild to moderate acne. It prevents the formation of small pimples, blackheads and whiteheads on the skin. It reduces excessive oil production of the skin and reduces inflammation or cleans the blocked pores. Adaferin Gel is a medication used in the treatment of mild to moderate acne. It prevents the formation of small pimples, blackheads and whiteheads on the skin. It reduces excessive oil production of the skin and reduces inflammation or cleans the blocked pores. Adaferin Gel is a medication used in the treatment of mild to moderate acne. It prevents the formation of small pimples, blackheads and whiteheads on the skin. It reduces excessive oil production of the skin and reduces inflammation or cleans the blocked pores.",
                        ),
                        8.height,
                        Container(
                          decoration: BoxDecoration(
                            color: AppColor.containerColorLight,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColor.borderColor),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.only(
                                  start: 12.w,
                                  end: 12.w,
                                  top: 12.h,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppTR.t.choose_pack_size,

                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        height: 1.0,
                                      ),
                                    ),
                                    Text(
                                      "3 ${AppTR.t.options}",

                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.sp,
                                        color: Get.theme.colorScheme.subTitle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              8.height,
                              Wrap(
                                children: List.generate(
                                  3,
                                  (index) => Card(
                                    elevation: 6,
                                    shadowColor: Colors.black26,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: IconLabel(
                                      icon: Icons.medication_outlined,
                                      label: "20 gm Gel",
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        16.height,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(bottom: 32.h, right: 16.w, left: 16.w),
            child: Row(
              children: [
                Text(
                  "12.00".appCurrency(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColor.secondaryColor,
                  ),
                ),
            36.width,
                Expanded(
                  child: CustomElevatedButton(
                    buttonName: AppTR.t.order_now,
                    radius: 32.r,
                    onPressed: () => cartController.addToCart(medicine),
                  ),
                ),
              ],
            ),
          ),

        );
      }
    );
  }
}
