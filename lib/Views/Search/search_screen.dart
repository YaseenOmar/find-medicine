import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Views/Home/Widgets/medicine_item.dart';
import 'package:find_medicine/Views/Home/Widgets/product_details_screen.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = .new();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = Get.width;
    final screenHeight = Get.height;
    final horizontalSpacing = screenWidth * 0.02;
    final verticalExtent = screenHeight * 0.28;
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.search, showBack: false),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          16.height,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: TextInputField(
              controller: searchController,
              isSearch: true,
              hintText: AppTR.t.search,
              onChanged: (result) {
                setState(() {});
              },
            ),
          ),
          16.height,
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Text(
                    AppTR.t.recent_searches,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                ),
                6.height,
                SizedBox(
                  height: 240.h,
                  child: ListView.separated(
                    itemCount: 20,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    itemBuilder: (context, index) => InkWell(
                      onTap: () => NavigatorHelper.jump(
                        to: () => ProductDetailsScreen(),
                      ),
                      child: MedicineItem(),
                    ),
                    separatorBuilder: (context, index) => 8.width,
                  ),
                ),
                16.height,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Text(
                    AppTR.t.popular_search,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                ),
                6.height,
                GridView.builder(
                  itemCount: 16,
                  shrinkWrap: true,
                  padding: EdgeInsetsDirectional.only(
                    start: 16.w,
                    end: 16.w,
                    // top: 6.h,
                    bottom: 84.h,
                  ),
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: horizontalSpacing,
                    crossAxisSpacing: horizontalSpacing,
                    mainAxisExtent: verticalExtent,
                  ),

                  itemBuilder: (context, index) => InkWell(
                    onTap: () =>
                        NavigatorHelper.jump(to: () => ProductDetailsScreen()),
                    child: MedicineItem(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
