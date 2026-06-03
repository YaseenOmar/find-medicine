import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:get/get.dart';

class CustomElevatedButton extends StatelessWidget {
  final String buttonName;
  final Function() onPressed;
  final bool isLoading;
  final double radius;
  final double height;
  final double width;
  final Color? fontColor;
  final Color? backgroundColor;
  final Color? borderSide;

  final Widget? icon;

  const CustomElevatedButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.isLoading = false,
    this.radius = 8,
    this.height = 48,
    this.width = double.infinity,
    this.fontColor = Colors.white,
    this.backgroundColor,
    this.borderSide,
    this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColor.primaryColor,
          //  backgroundColor: backgroundColor ?? Get.theme.colorScheme.onSurface,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            // side: BorderSide(color: borderSide ?? Get.theme.colorScheme.onSurface),
            side: BorderSide(color: borderSide ?? AppColor.primaryColor),
          ),
        ),
        child: isLoading
            ? Center(
                child: CircularProgressIndicator.adaptive(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    fontColor ?? Get.theme.colorScheme.surface,
                  ),
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      buttonName,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: fontColor ?? Get.theme.colorScheme.surface,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (icon != null) ...[8.width, icon!],
                ],
              ),
      ),
    );
  }
}
