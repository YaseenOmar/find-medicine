import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_bottom_sheet.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Cart/Widgets/delivery_options_card.dart';
import 'package:find_medicine/Views/Cart/Widgets/order_summary_card.dart';
import 'package:find_medicine/Views/Cart/Widgets/payment_methods.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/bottom_navigat_bar.dart';
import 'package:find_medicine/success_screen.dart';
import 'package:find_medicine/Widgets/build_stepper.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/dashed_rect.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int currentStep = 1;
  AppPaymentMethod _paymentMethod = AppPaymentMethod.payPal;
  DeliveryOption _selectedDeliveryOption = DeliveryOption.standard;

  late TextEditingController cityController;
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();
    cityController = .new();
    passwordController = .new();

  }

  @override
  void dispose() {
    cityController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  void _onPaymentStep() {
    // ✨ منطق التحقق قبل الانتقال للمرحلة التالية
    // if (_selectedDeliveryOption == null) {
    //   SnackBarHelper.showSnackBar(
    //     message: "يرجى اختيار طريقة التوصيل",
    //     error: true,
    //   );
    //
    //   return;
    // }
    // if (_paymentMethod == null) {
    //   SnackBarHelper.showSnackBar(
    //     message: "يرجى اختيار طريقة الدفع",
    //     error: true,
    //   );
    //
    //   return;
    // }
    setState(() {
      currentStep = 2;
    });
  }

  void _onPaymentCompletedStep() {
    /// Confirm Payment
    NavigatorHelper.jump(
      to: () => SuccessScreen(
        title: AppTR.t.orderReceivedTitle,
        subtitle: AppTR.t.orderReceivedSubtitle,
        buttonName: AppTR.t.goToHomeButton,
        onPressed: () => NavigatorHelper.jump(
          to: () => BottomNavigateBar(),
          replaceAll: true,
        ),
      ),
      replace: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightScaffoldColor,
      appBar: PharmacyAppBar(title: AppTR.t.payment),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: BuildStepper(
                currentStep: currentStep,
                steps:  [AppTR.t.selection, AppTR.t.confirmation],
                activeColor: AppColor.secondaryColor,
                inactiveColor: AppColor.borderColor,
                activeTextColor: Colors.white,
                inactiveTextColor: AppColor.textColor.changeOpacity(0.5),
                onStepTapped: (index) {
                  print("Tapped on step ${index + 1}");
                },
              ),
            ),
            16.height,
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: currentStep == 1 ? _buildStepOne() : _buildStepTwo(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          bottom: 24.h,
          top: 12.h,
        ),
        child: CustomElevatedButton(
          buttonName: currentStep == 1
              ? AppTR.t.continueToConfirmation
              : AppTR.t.confirmOrderAndPayment,
          onPressed: () {
            if (currentStep == 1) {
              _onPaymentStep();
            } else {
              _onPaymentCompletedStep();
            }
          },
        ),
      ),
    );
  }

  Widget _buildStepOne() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           TitleText(title: AppTR.t.deliveryAddress),
          10.height,
          DashedRect(
            radius: Radius.circular(12.r),
            color: AppColor.textColor.changeOpacity(0.5),
            strokeWidth: 1.5,
            dashPattern: const [6, 4],
            child: InkWell(
              onTap: () {
                // Show Add Address Form in a Bottom Sheet
                AppBottomSheet.show(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTR.t.addNewAddress,
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                        ),
                        20.height,
                        TextInputField(
                          controller: cityController,
                          label:"المدينة" ,
                          labelColor: AppColor.primaryColor,
                          hintText:"المدينة",
                          inputType: TextInputType.text,
                          inputAction: TextInputAction.next,
                        ),

                        12.height,
                        TextInputField(
                          controller:passwordController ,
                          label:"تفاصيل العنوان" ,
                          labelColor: AppColor.primaryColor,
                          hintText: "تفاصيل العنوان",
                          inputType: TextInputType.text,
                          inputAction: TextInputAction.done,
                        ),

                        24.height,
                        CustomElevatedButton(buttonName: "حفظ العنوان",  onPressed: () {
                          Get.back();
                        },),

                      ],
                    ),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                height: 50.h,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_circle_outline_rounded,
                        color: AppColor.textColor,
                      ),
                      8.width,
                      Text(
                        AppTR.t.addNewAddress,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),


          24.height,
           TitleText(title: AppTR.t.deliveryOptions),
          10.height,

          SizedBox(
            height: 130.h,
            child: DeliveryOptionsCard(
              selectedOption: _selectedDeliveryOption,
              onOptionChanged: (val) =>
                  setState(() => _selectedDeliveryOption = val),
            ),
          ),
          24.height,
           TitleText(title: AppTR.t.paymentMethods),
          10.height,
          SizedBox(
            height: 200.h,
            child: PaymentMethods(
              selectedMethod: _paymentMethod,
              onMethodChanged: (val) => setState(() => _paymentMethod = val),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepTwo() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderSummaryCard(expandable: false),
          24.height,

          _buildConfirmationCard(
            icon: Icons.location_on_outlined,
            title: AppTR.t.willBeDeliveredTo,
            child: const Text(
              "4140 Parker Rd. Allentown, New Mexico 31134",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
          16.height,
          _buildConfirmationCard(
            icon: Icons.credit_card_outlined,
            title: AppTR.t.selectedPaymentMethod,
            child: Row(
              children: [
                Image.asset(_paymentMethod.icon(), height: 32.w),
                12.width,
                Text(
                  _paymentMethod.title(),
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(color: AppColor.borderColor),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColor.secondaryColor, size: 28.sp),
            16.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColor.textColor.changeOpacity(0.7),
                    ),
                  ),
                  8.height,
                  child,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
