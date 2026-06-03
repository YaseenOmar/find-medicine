import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Views/Home/Widgets/medicine_item.dart';
import 'package:find_medicine/Views/Home/Widgets/product_details_screen.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MostSoldMedicineScreen extends StatefulWidget {
  const MostSoldMedicineScreen({super.key});

  @override
  State<MostSoldMedicineScreen> createState() => _MostSoldMedicineScreenState();
}

class _MostSoldMedicineScreenState extends State<MostSoldMedicineScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = Get.width;
    final screenHeight = Get.height;

    final horizontalSpacing = screenWidth *  0.02;
    final verticalExtent = screenHeight * 0.29;
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.medicine),
      body: GridView.builder(
        itemCount: 16,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: horizontalSpacing,
          crossAxisSpacing: horizontalSpacing,
          mainAxisExtent: verticalExtent,
        ),
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 16.h),

        itemBuilder: (context, index) => InkWell(
          onTap: () => NavigatorHelper.jump(to: () => ProductDetailsScreen()),
          child: MedicineItem(),
        ),
      ),
    );
  }
}
