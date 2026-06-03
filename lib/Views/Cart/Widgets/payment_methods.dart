import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentMethods extends StatefulWidget {
  final AppPaymentMethod selectedMethod;
  final ValueChanged<AppPaymentMethod> onMethodChanged;

  const PaymentMethods({
    super.key,
    required this.selectedMethod,
    required this.onMethodChanged,
  });

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  final List<AppPaymentMethod> _supporterMethods = AppPaymentMethod.values;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: _supporterMethods.length,
        itemBuilder: (context, index) {
          final method = _supporterMethods[index];
          return _buildMethodCard(method);
        },
        separatorBuilder: (context, index) => 20.width,
      ),
    );
  }

  Widget _buildMethodCard(AppPaymentMethod method) {
    final isSelected = widget.selectedMethod == method;

    final borderColor = isSelected ? AppColor.primaryColor : Colors.transparent;
    final bgColor = isSelected
        ? AppColor.primaryColor.changeOpacity(0.05)
        : AppColor.lightScaffoldColor;
    final shadowColor = isSelected
        ? AppColor.primaryColor.changeOpacity(0.2)
        : Colors.black.changeOpacity(0.08);

    return GestureDetector(
      onTap: () => widget.onMethodChanged(method),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 100.w,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(method.icon(), height: 36.h),
                  8.height,
                  Text(
                    method.title(),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColor.textColor,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                top: -8,
                right: -8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    color: AppColor.primaryColor,
                    size: 22.sp,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
