import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/style_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Models/Custom/bnb_model.dart';
import 'package:find_medicine/Views/Cart/cart_screen.dart';
import 'package:find_medicine/Views/Consultation/my_consultations_screen.dart';
import 'package:find_medicine/Views/Home/home_screen.dart';
import 'package:find_medicine/Views/Profile/profile_screen.dart';
import 'package:find_medicine/Views/Search/search_screen.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BottomNavigateBar extends StatefulWidget {
  final int initialPage;

  const BottomNavigateBar({super.key, this.initialPage = 0});

  @override
  State<BottomNavigateBar> createState() => _MainScreenState();
}

class _MainScreenState extends State<BottomNavigateBar> {
  List<BnbModel> get _list => [
    BnbModel(
      icon: Assets.iconsHome,
      title: AppTR.t.home,
      widget: const HomeScreen(),
    ),

    BnbModel(
      icon: Assets.iconsSearch,
      title: AppTR.t.search,
      widget: const SearchScreen(),
    ),
    BnbModel(
      icon: Assets.iconsConsultation,
      title: AppTR.t.consults,
      widget: const MyConsultationsScreen(),
    ),
    BnbModel(
      icon: Assets.iconsCart,
      title: AppTR.t.cart,
      widget: const CartScreen(),
    ),
    BnbModel(
      icon: Assets.iconsProfile,
      title: AppTR.t.profile,
      widget: const ProfileScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StyleController>(
      builder: (style) {
        return PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) async {},
          child: Scaffold(
            extendBody: style.index == 1,
            body: Column(
              children: [
                Expanded(child: _list[style.index].widget),
              ],
            ),
            bottomNavigationBar: _bnb(style),
          ),
        );
      },
    );
  }

  Widget _bnb(StyleController style) {
    return Container(
      height: 80.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
        boxShadow: AppStyles.primaryShadow(
          blur: 14,
          // blur: 12,
          opacity: 0.1,
          // offset: const Offset(0, -4),
          color: AppColor.primaryColor.changeOpacity(.12),
        ),
      ),

      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        currentIndex: style.index,
        onTap: (i) => style.index = i,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedFontSize: 0,
        items: _list.indexed.map((e) {
          int i = e.$1;
          bool selected = i == style.index;
          Color color = Theme.of(context).primaryColor;
          return BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  _list[i].icon,
                  width: 26.w,
                  colorFilter: (selected ? color : AppColor.textColor)
                      .toColorFilter(),
                ),
                2.height,
                Text(
                  selected ? _list[i].title : '',
                  style: TextStyle(
                    color: color,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // 4.height,
                // CircleAvatar(
                //   radius: 2.h,
                //   backgroundColor: selected ? color : Colors.transparent,
                // ),
              ],
            ),
            label: '',
          );
        }).toList(),
      ),
    );
  }
}
