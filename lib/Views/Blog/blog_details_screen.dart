import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/animated_back_button.dart';
import 'package:find_medicine/Widgets/custom_divider.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BlogDetailsScreen extends StatefulWidget {


  const BlogDetailsScreen({super.key});

  @override
  State<BlogDetailsScreen> createState() => _BlogDetailsScreenState();
}

class _BlogDetailsScreenState extends State<BlogDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300.h, // ارتفاع الـ AppBar عندما يكون ممتدًا
            pinned: true, // تثبيت الـ AppBar في الأعلى عند التمرير
            stretch: true, // السماح للـ AppBar بالتمدد قليلاً عند سحبه
            backgroundColor: AppColor.primaryColor,
            leading: Padding(
              padding: EdgeInsetsDirectional.only(start: 12.w),
              child: const AnimatedBackButton(),
            ),
            actions: [
              // زر المشاركة
              IconButton(
                icon: const Icon(Icons.share_outlined, color: Colors.white),
                onPressed: () {
              ///
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [

                  AppAssetHelper.cachedImage(
                    testImage,
                  ),

                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                        stops: [0.5, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "5 نصائح للحفاظ على صحة القلب",
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.textColor,
                        ),
                      ),
                      16.height,

                      Row(
                        children: [
                          AppAssetHelper.cachedDecorationImage(doctorImage,
                            width: 40.w,
                            height: 40.h,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          12.width,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "د. لينا راشد",
                                style:
                                TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                              ),
                              Text(
                               "13/1/2026",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Get.theme.colorScheme.subTitle,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const CustomDivider(height: 30),

                  Text(
                    tempLongString(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.subTitle,
                      height: 1.6,
                    ),
                  ),
                  const CustomDivider(height: 40),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "اقرأ أيضاً",
                        style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColor.textColor),
                      ),
                      16.height,
                      SizedBox(
                        height: 180.h, // ارتفاع محدد للشريط الأفقي
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          separatorBuilder: (context, index) => 16.width,
                          itemBuilder: (context, index) {
                            return SizedBox(
                              width: 150.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: AppAssetHelper.cachedDecorationImage(
                                      "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae",
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                  ),
                                  8.height,
                                  Text(
                                    "اللياقة البدنية",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                    TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  32.height,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}


