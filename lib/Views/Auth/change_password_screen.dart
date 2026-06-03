import 'dart:ui';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/data_checker.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with TickerProviderStateMixin, DataChecker, SnackBarHelper {
  late TextEditingController oldPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  // Animation Controllers
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    oldPasswordController = .new();
    newPasswordController = .new();
    confirmPasswordController = .new();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();

    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.imagesBackground),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                70.height,
                Lottie.asset(Assets.lottieHeartbeat, height: 120.h),
                12.height,

                FadeTransition(
                  opacity: _fadeAnimation,
                  child: buildGlassContainer(context),
                ),
                40.height,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGlassContainer(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 28.w),
          decoration: BoxDecoration(
            color: Colors.white.changeOpacity(0.15),
            borderRadius: BorderRadius.circular(25.r),
            border: Border.all(
              color: Colors.white.changeOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: _buildForm(),
        ),
      ),
    );
  }

  Widget _buildForm() {
    const Color color = Colors.white;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "تغيير كلمة المرور", // Changed Text
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 24.sp,
          ),
        ),
        6.height,
        Text(
          "أدخل كلمة المرور الجديدة أدناه.", // Changed Text
          style: TextStyle(
            color: color.changeOpacity(0.8),
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
        ),
        24.height,
        TextInputField(
          label: "كلمة المرور القديمة", // Changed Text
          controller: oldPasswordController,
          hintText: "••••••••",
          obscure: true,
          inputAction: TextInputAction.next,
        ),
        12.height,
        TextInputField(
          label: "كلمة المرور الجديدة", // Changed Text
          controller: newPasswordController,
          hintText: "••••••••",
          obscure: true,
          inputAction: TextInputAction.next,
        ),
        12.height,
        TextInputField(
          label: "تأكيد كلمة المرور الجديدة", // Changed Text
          controller: confirmPasswordController,
          hintText: "••••••••",
          obscure: true,
          inputAction: TextInputAction.done,
        ),
        20.height,
        CustomElevatedButton(
          buttonName: "تغيير كلمة المرور", // Changed Text
          isLoading: isLoading,
          width: double.infinity,
          height: 52.h,
          backgroundColor: AppColor.secondaryColor,
          borderSide: AppColor.secondaryColor,
          onPressed: () async => await performChangePassword(),
        ),
      ],
    );
  }

  Future<void> performChangePassword() async {
    if (_checkData()) {
      await changePassword();
    }
  }

  Future<void> changePassword() async {
    setState(() => isLoading = true);
    try {
      await Future.delayed(const Duration(seconds: 2));
      NavigatorHelper.jump(to: () => const LoginScreen(), replace: true);
    } catch (e) {
      print('🔥 $e');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  bool _checkData() {
    if (!checkText(
      text: oldPasswordController.text,
      message: "الرجاء إدخال كلمة المرور القديمة", // Changed Text
    )) {
      return false;
    }
    if (!checkText(
      text: newPasswordController.text,
      message: "الرجاء إدخال كلمة المرور الجديدة", // Changed Text
    )) {
      return false;
    }
    if (!checkText(
      text: confirmPasswordController.text,
      message: "الرجاء تأكيد كلمة المرور الجديدة", // Changed Text
    )) {
      return false;
    }
    checkPasswords(
      pass1: newPasswordController.text,
      pass2: confirmPasswordController.text,
      emptyMessage: AppTR.t.passwordEmpty,
      mismatchMessage: AppTR.t.passwordsDoNotMatch,
    );
    return true;
  }
}
