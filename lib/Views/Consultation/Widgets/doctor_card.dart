import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/general_extension.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/consultation_booking.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/favorite_icon.dart';
import 'package:find_medicine/Widgets/rating_stars.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: Get.theme.colorScheme.surface,
     border: Border.all(color: AppColor.borderColor),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AppAssetHelper.cachedDecorationImage(
                  doctorImage,
                  errorBuilder: Image.asset(Assets.imagesDoctor),
                  borderRadius: BorderRadius.circular(15.r),
                  height: 180.h,
                  width: double.infinity,
                ),

                const Positioned(top: 12, right: 12, child: FavoriteIcon()),
              ],
            ),
            12.height,

            Text(
              "د. سارة وليد",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
                color: AppColor.textColor,
              ),
            ),
            4.height,
            Text(
              "طبيبة جلدية|  8 ${AppTR.t.yearsExperience}",
              style: TextStyle(
                color: AppColor.textColor.changeOpacity(0.7),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            10.height,

            RatingStars(rating: 4.5, totalReviews: 123, starSize: 18.sp),
            16.height,

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "50".appCurrency(),

                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: AppColor.secondaryColor,
                  ),
                ),

                CustomElevatedButton(
                  onPressed: () =>
                      NavigatorHelper.jump(to: () => ConsultationBooking()),
                  buttonName: AppTR.t.bookNow,
                  width: 140.w,
                  height: 45.h,
                  radius: 12.r,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
