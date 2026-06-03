import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/dialog_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DeliveryOptionsCard extends StatefulWidget {
  final DeliveryOption selectedOption;
  final ValueChanged<DeliveryOption> onOptionChanged;

  const DeliveryOptionsCard({
    super.key,
    required this.selectedOption,
    required this.onOptionChanged,
  });

  @override
  State<DeliveryOptionsCard> createState() => _DeliveryOptionsCardState();
}

class _DeliveryOptionsCardState extends State<DeliveryOptionsCard> {
  void _handleOptionTap(DeliveryOption option) {
    if (option == DeliveryOption.fast &&
        widget.selectedOption != DeliveryOption.fast) {
      DialogHelper.showCustomDialog(
        title: AppTR.t.alert,
        content: Text(AppTR.t.fastDeliveryPaidNotice),
        confirmText: AppTR.t.confirm,
        onConfirm: () async {
          Get.back();
          widget.onOptionChanged(option);
        },
      );
    } else {
      widget.onOptionChanged(option);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildOptionBox(DeliveryOption.standard)),
        16.width,
        Expanded(child: _buildOptionBox(DeliveryOption.fast)),
      ],
    );
  }

  Widget _buildOptionBox(DeliveryOption option) {
    final isSelected = widget.selectedOption == option;

    final borderColor = isSelected
        ? AppColor.primaryColor
        : AppColor.borderColor;
    final titleColor = isSelected
        ? AppColor.primaryColor
        : AppColor.textColor.changeOpacity(0.8);
    final iconColor = isSelected
        ? AppColor.primaryColor
        : AppColor.textColor.changeOpacity(0.6);

    return GestureDetector(
      onTap: () => _handleOptionTap(option),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColor.lightScaffoldColor,
          border: Border.all(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColor.primaryColor.changeOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              children: [
                Icon(option.icon, size: 32.sp, color: iconColor),
                8.height,
                Text(
                  option.title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                4.height,
                Text(
                  option.subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColor.textColor.changeOpacity(0.6),
                  ),
                ),
              ],
            ),
            if (isSelected)
              Positioned(
                top: -24,
                left: -20,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
