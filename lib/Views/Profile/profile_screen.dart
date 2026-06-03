import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Controllers/auth_controller.dart';
import 'package:find_medicine/Controllers/lang_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/app_bottom_sheet.dart';
import 'package:find_medicine/Helpers/dialog_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Auth/change_password_screen.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/Views/Cart/Widgets/payment_methods.dart';
import 'package:find_medicine/Widgets/build_info_card.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/iInfo_tile.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/bottom_navigat_bar.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();

    passwordController = .new();
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.profile, showBack: false),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20.r, horizontal: 16.r),
        child: GetBuilder<LangController>(
          builder: (langController) {
            return Column(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).primaryColor.changeOpacity(0.7),
                          width: 2.5.w,
                        ),
                      ),
                      child: ClipOval(
                        child: AppAssetHelper.cachedDecorationImage(
                          testImage,
                          width: 110.w,
                          height: 110.w,
                          fit: BoxFit.cover,
                          errorBuilder: SvgPicture.asset(
                            Assets.iconsProfile,
                            width: 110.w,
                            height: 110.w,
                          ),
                        ),
                      ),
                    ),

                    18.height,
                    Text(
                      "ياسين عمر زقوت ", // User Name
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    6.height,
                    Text(
                      "yaseen.z@example.com", // User Email
                      style: TextStyle(
                        color: Get.theme.colorScheme.disabled,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),

                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                24.height,
                BuildInfoCard(
                  title: AppTR.t.my_account_health,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoTile(
                        icon: Icons.person_outline,
                        title: AppTR.t.edit_profile,
                        onTap: () {
                          /* Navigate to Edit Profile Screen */
                        },
                      ),
                      InfoTile(
                        icon: Icons.calendar_month_outlined,
                        title: AppTR.t.myConsultations,
                        onTap: () => NavigatorHelper.jump(
                          to: () => BottomNavigateBar(initialPage: 2),
                        ),
                      ),
                      InfoTile(
                        icon: Icons.favorite_border,
                        title: AppTR.t.favorite_doctors,
                        onTap: () {
                          /* Navigate to Favorite Doctors Screen */
                        },
                      ),
                      InfoTile(
                        icon: Icons.payment_outlined,
                        title: AppTR.t.paymentMethods,
                        onTap: () {
                          AppBottomSheet.show(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 20.h,
                                horizontal: 16.w,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppTR.t.choose_payment_method,
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  16.height,
                                  PaymentMethods(
                                    selectedMethod:
                                        AppPaymentMethod.cashDelivery,
                                    onMethodChanged: (method) {
                                      debugPrint("Selected method: $method");
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                16.height,

                BuildInfoCard(
                  title: AppTR.t.settings,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoTile(
                        icon: Icons.notifications_outlined,
                        title: AppTR.t.notifications,
                        onTap: () {
                          /* Navigate to Notifications Settings */
                        },
                      ),
                      InfoTile(
                        icon: Icons.lock_outline,
                        title: AppTR.t.security,
                        onTap: () => NavigatorHelper.jump(
                          to: () => ChangePasswordScreen(),
                        ),
                      ),

                      //    ThemeSwitch(),
                      InfoTile(
                        icon: Icons.language_outlined,
                        title: AppTR.t.language,
                        onTap: () {
                          AppBottomSheet.show(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 20.h,
                                horizontal: 16.w,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppTR.t.choose_language,
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  16.height,
                                  InfoTile(
                                    icon: Icons.language,
                                    title: AppTR.t.arabic,
                                    onTap: () {
                                      langController.setLanguage('ar');
                                      Get.back();
                                    },
                                    trailing: langController.lang == 'ar'
                                        ? Icon(
                                            Icons.check,
                                            color: Get.theme.primaryColor,
                                          )
                                        : null,
                                  ),

                                  InfoTile(
                                    icon: Icons.language,
                                    title: AppTR.t.english,
                                    onTap: () {
                                      langController.setLanguage('en');
                                      Get.back();
                                    },
                                    trailing: langController.lang == 'en'
                                        ? Icon(
                                            Icons.check,
                                            color: Get.theme.primaryColor,
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                16.height,

                BuildInfoCard(
                  title: AppTR.t.support_help,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoTile(
                        icon: Icons.help_outline,
                        title: AppTR.t.help_center,
                        onTap: () {},
                      ),
                      InfoTile(
                        icon: Icons.policy_outlined,
                        title:AppTR.t.privacy_policy,
                        onTap: () {},
                      ),
                      24.height,
                      CustomElevatedButton(
                        buttonName:AppTR.t.delete_account,
                        backgroundColor: Colors.transparent,
                        borderSide: Colors.transparent,
                        fontColor: Colors.red.shade700,
                        icon: Icon(
                          Icons.delete_forever,
                          color: Colors.red.shade700,
                        ),
                        onPressed: showDeleteAccountDialog,
                      ),
                    ],
                  ),
                ),

                24.height,

                CustomElevatedButton(
                  buttonName: AppTR.t.logout,
                  backgroundColor: Colors.transparent,
                  borderSide: Colors.transparent,
                  fontColor: Colors.red,
                  icon: const Icon(Icons.logout, color: Colors.red),
                  onPressed: showLogOutDialog,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  final authController = Get.find<AuthController>();

  ///? Logout
  void showLogOutDialog() {
    DialogHelper.showCustomDialog(
      title: AppTR.t.logout,
      content: Text(
        "هل أنت متأكد من رغبتك في تسجيل الخروج؟",
        textAlign: TextAlign.center,
      ),
      confirmText: AppTR.t.exit,
      confirmWidth: 64.w,
      onConfirm: () async => await _logOut(),
    );
  }

  Future<void> _logOut() async {
    await authController.logout();

    Get.back(); // close dialog

    NavigatorHelper.jump(to: () => const LoginScreen(), replace: true);
  }

  ///? Delete Account
  void showDeleteAccountDialog() {
    DialogHelper.showCustomDialog(
      title:AppTR.t.delete_account,
      content: TextInputField(
        label: AppTR.t.delete_account_password_prompt,
        labelColor: Colors.black,
        controller: passwordController,
        hintText: "••••••••",
        obscure: true,
        inputAction: TextInputAction.done,
      ),
      confirmText: AppTR.t.delete,
      confirmWidth: 66.w,
      onConfirm: () async => await _deleteAccount(),
    );
  }

  Future<void> _deleteAccount() async {
    try {
      await authController.deleteAccount(passwordController.text.trim());
      Get.back(); // close dialog
      NavigatorHelper.jump(to: () => const LoginScreen(), replaceAll: true);
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
