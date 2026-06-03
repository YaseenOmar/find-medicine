import 'package:find_medicine/Helpers/app_url_launcher.dart';
import 'package:find_medicine/Widgets/custom_divider.dart';
import 'package:find_medicine/Widgets/iInfo_tile.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PhoneActionBottomSheet extends StatelessWidget {
  final String phone;

  const PhoneActionBottomSheet({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InfoTile(
            icon: Icons.call,
            title: AppTR.t.phone_call,
            onTap: () {
              Get.back();
              AppUrlLauncher.openPhone(phone);
            },
          ),
          const CustomDivider(),
          InfoTile(
            icon: Icons.aspect_ratio,
            title: AppTR.t.whatsapp,
            onTap: () {
              Get.back();
              AppUrlLauncher.openWhatsApp(phone: phone);
            },
          ),
        ],
      ),
    );
  }
}