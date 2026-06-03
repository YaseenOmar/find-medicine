import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/Widgets/build_medication_tile.dart';
import 'package:find_medicine/bottom_navigat_bar.dart';
import 'package:find_medicine/Widgets/build_info_row.dart';
import 'package:find_medicine/Widgets/custom_divider.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrescriptionScreen extends StatefulWidget {
  const PrescriptionScreen({super.key});

  @override
  State<PrescriptionScreen> createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  final List<Medicine> prescribedMedicines = [
    Medicine(
      name: "Crestor 10mg",
      price:" 85.0",
      imageUrl: "image_url_1",
    ),
    Medicine(
      name: "Panadol Extra",
      price: "15.5",
      imageUrl: testImage,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(
      builder: (cartController) {
        return Scaffold(
          backgroundColor: AppColor.containerColorLight,
          appBar: PharmacyAppBar(title: AppTR.t.medical_prescription),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: AppStyles.primaryShadow(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "د. سارة وليد",
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColor.textColor,
                            ),
                          ),
                          Text(
                            "طبيبة جلدية",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: Get.theme.colorScheme.subTitle,
                            ),
                          ),
                        ],
                      ),

                      Icon(
                        Icons.local_hospital,
                        color: AppColor.secondaryColor,
                        size: 40.sp,
                      ),
                    ],
                  ),

                  CustomDivider(height: 30),

                  BuildInfoRow(title:AppTR.t.patient_name, value: "محمد عبد الله"),
                  BuildInfoRow(title:  AppTR.t.issue_date, value: "2026-01-05"),
                  BuildInfoRow(title:  AppTR.t.prescription_number, value: "RX-84351"),

                  CustomDivider(height: 30),
                  Text(
                    AppTR.t.prescribed_meds,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  10.height,
                  ListView.separated(
                    itemCount: prescribedMedicines.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemBuilder: (context, index) {
                      final medicine = prescribedMedicines[index];
                      return BuildMedicationTile(medicine: medicine);
                    },
                    separatorBuilder: (context, index) =>
                    const CustomDivider(height: 10),
                  ),
                  CustomDivider(height: 30),

                  // AppAssetHelper.cachedDecorationImage(doctorImage, height: 50.h, width: 120.w,
                  //   borderRadius:BorderRadius.circular( 16.r),
                  // ),
                  Text(
                    AppTR.t.doctor_signature,
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "د. سارة وليد",
                    style: TextStyle(   color: Get.theme.colorScheme.subTitle,),
                  ),
                ],
              ),
            ),
          ),

          bottomNavigationBar: Container(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              bottom: 24.h,
              top: 12.h,
            ),
            decoration: BoxDecoration(
              color: AppColor.lightScaffoldColor,
              boxShadow: AppStyles.primaryShadow(),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomElevatedButton(
                  buttonName: AppTR.t.order_prescribed_meds_now,
                  onPressed: () {
                    // 3. أضف جميع الأدوية الموجودة في الوصفة إلى السلة
                    for (final medicine in prescribedMedicines) {
                      cartController.addToCart(medicine);
                    }

                    // 4. بعد الإضافة، انتقل إلى شاشة السلة (صفحة رقم 3 في BottomNavigateBar)
                    NavigatorHelper.jump(
                      to: () => BottomNavigateBar(initialPage: 3),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart_checkout_rounded,color: Colors.white,),
                  radius: 24.r,
                ),

                8.height,

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton.icon(
                      icon: Icon(Icons.share_outlined, size: 20.sp),
                      label:  Text(AppTR.t.share),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColor.primaryColor,
                      ),
                      onPressed: () {},
                    ),
                    TextButton.icon(
                      icon: Icon(Icons.download_outlined, size: 20.sp),
                      label:  Text(AppTR.t.download_pdf),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColor.primaryColor,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
