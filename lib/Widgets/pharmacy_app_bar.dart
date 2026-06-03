import 'package:find_medicine/Consts/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Widgets/animated_back_button.dart';
class PharmacyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBack;

  const PharmacyAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBack = true,
  });

  @override
  Size get preferredSize => Size.fromHeight(64.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // elevation: 0,
      // toolbarHeight: 280,
      //  forceMaterialTransparency: true,
      backgroundColor: AppColor.primaryColor,
      centerTitle: true,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(40.r),
          right: Radius.circular(40.r),
        ),
      ),
      titleSpacing: 3,
      leading: showBack
          ? Padding(
              padding: EdgeInsetsDirectional.only(
                start: 8.w,
                top: 6.h,
                bottom: 6.h,
              ),
              child: const AnimatedBackButton(),
            )
          : null,

      title: Text(
        title,
        maxLines: 6,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 16.sp,
          color: Colors.white,
          fontWeight: FontWeight.w600,
          letterSpacing: .3,
        ),
      ),

      actions: actions == null
          ? null
          : [
              Padding(
                padding: EdgeInsetsDirectional.only(end: 8.w),
                child: Row(children: actions!),
              ),
            ],
    );
  }
}
