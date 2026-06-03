import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/ChatBot/chat_bot_screen.dart';
import 'package:find_medicine/Views/Consultation/all_doctors_screen.dart';
import 'package:find_medicine/Views/Consultation/doctor_profile_screen.dart';
import 'package:find_medicine/Views/Blog/Widgets/blog_item.dart';
import 'package:find_medicine/Views/Home/Widgets/capsule_item.dart';
import 'package:find_medicine/Views/Consultation/Widgets/doctor_card.dart';
import 'package:find_medicine/Views/Home/Widgets/medicine_item.dart';
import 'package:find_medicine/Views/Home/Widgets/most_sold_banner_card.dart';
import 'package:find_medicine/Views/Blog/blog_details_screen.dart';
import 'package:find_medicine/Views/Blog/blog_screen.dart';
import 'package:find_medicine/Views/Home/most_sold_medicine_screen.dart';
import 'package:find_medicine/Views/Home/Widgets/product_details_screen.dart';
import 'package:find_medicine/Widgets/icon_view_all.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightScaffoldColor,
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 250.h,
            backgroundColor: AppColor.primaryColor,
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_outlined,
                  color: AppColor.textColor,
                  size: 32.sp,
                ),
              ),
              InkWell(
                onTap: () => NavigatorHelper.jump(to: () => ChatBotScreen()),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                  child: AppAssetHelper.svgImage(
                    Assets.iconsChatBot,
                    color: AppColor.textColor,
                  ),
                ),
              ),
              16.width,
            ],

            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${AppTR.t.hello} Yaseen",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textColor,
                  ),
                ),
                Text(
                  AppTR.t.welcome,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColor.textColor.changeOpacity(0.7),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppStyles.warmPrimaryGradient()
                    ),
                  ),

                  /// AD Swiper
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SizedBox(
                        height: 180.h,
                        child: Swiper(
                          itemCount: 3,
                          autoplay: true,
                          autoplayDelay: 5000,
                          pagination: SwiperPagination(
                            alignment: Alignment.bottomCenter,
                            builder: DotSwiperPaginationBuilder(
                              color: Colors.white70,
                              activeColor: AppColor.secondaryColor,
                              size: 8.0,
                              activeSize: 10.0,
                            ),
                          ),
                          itemBuilder: (BuildContext context, int index) =>
                              MostSoldBannerCard(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsetsDirectional.only(top: 16.h, bottom: 32.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Categories
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: TitleText(title: AppTR.t.categories),
                  ),
                  6.height,
                  SizedBox(
                    height: 122.h,
                    child: ListView.separated(
                      itemCount: medicineTypesDummy.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      itemBuilder: (context, index) => InkWell(
                        onTap: () => NavigatorHelper.jump(
                          to: () => MostSoldMedicineScreen(),
                        ),
                        child: CapsuleItem(
                          name: medicineTypesDummy[index]["name"],
                          image: medicineTypesDummy[index]["image"],
                        ),
                      ),
                      separatorBuilder: (context, index) => 8.width,
                    ),
                  ),
                  20.height,

                  /// Most Sold Medicine
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(title: AppTR.t.most_sold_medicine),
                        IconViewAll(
                          onTap: () => NavigatorHelper.jump(
                            to: () => MostSoldMedicineScreen(),
                          ),
                        ),
                      ],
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

                  ///
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(title: AppTR.t.ourDoctors),
                        IconViewAll(
                          onTap: () => NavigatorHelper.jump(
                            to: () => AllDoctorsScreen(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  6.height,

                  SizedBox(
                    height: 400.h,
                    child: Swiper(
                      itemCount: 8,
                      layout: SwiperLayout.STACK,
                      itemWidth: 320.w,
                      itemHeight: 400.h,

                      pagination: SwiperPagination(
                        alignment: Alignment.bottomCenter,

                        builder: DotSwiperPaginationBuilder(
                          color: Colors.grey.shade400,

                          activeColor: AppColor.primaryColor,
                          size: 8.0,
                          activeSize: 12.0,
                          space: 4.0,
                        ),
                      ),

                      itemBuilder: (BuildContext context, int index) =>
                          GestureDetector(
                            onTap: () => NavigatorHelper.jump(
                              to: () => DoctorProfileScreen(),
                            ),
                            child: DoctorCard(),
                          ),
                    ),
                  ),
                  16.height,


                  /// Blog Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(title: AppTR.t.blog),
                        IconViewAll(
                          onTap: () =>
                              NavigatorHelper.jump(to: () => BlogScreen()),
                        ),
                      ],
                    ),
                  ),
                  6.height,
                  SizedBox(
                    height: 140.h,
                    child: ListView.separated(
                      itemCount: 20,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      itemBuilder: (context, index) => InkWell(
                        onTap: () =>
                            NavigatorHelper.jump(to: () => BlogDetailsScreen()),
                        child: BlogItem(),
                      ),
                      separatorBuilder: (context, index) => 8.width,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

  }
}
