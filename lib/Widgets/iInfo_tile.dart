import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class InfoTile extends StatelessWidget {
  final IconData icon;
  final Widget? trailing;
  final String title;
  final String? subTitle;
  final Function()? onTap;
  const InfoTile({
    super.key,
    required this.icon,
    this.trailing,
    required this.title,
    this.subTitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColor.primaryColor,),
      onTap: onTap,
      title: Text(
        title,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: subTitle == null
          ? null
          : Text(
              subTitle!,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Get.theme.colorScheme.subTitle,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      trailing: trailing,
    );
  }
}
