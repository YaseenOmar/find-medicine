import 'dart:ui';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/data_checker.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/build_stepper.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/pin_code_field.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with TickerProviderStateMixin, DataChecker {
  late TextEditingController emailController;
  late TextEditingController codeController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  bool isLoading = false;
  int _currentStep = 1;
  final List<String> steps = [
    AppTR.t.stepRecover,
    AppTR.t.stepVerify,
    AppTR.t.stepReset,
  ];

  @override
  void initState() {
    super.initState();
    emailController = .new();
    codeController = .new();
    newPasswordController = .new();
    confirmPasswordController = .new();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    emailController.dispose();
    codeController.dispose();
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
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: buildGlassContainer(context),
              ),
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
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          decoration: BoxDecoration(
            color: Colors.white.changeOpacity(0.15),
            borderRadius: BorderRadius.circular(25.r),
            border: Border.all(
              color: Colors.white.changeOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BuildStepper(
                currentStep: _currentStep,
                steps: steps,
                activeColor: AppColor.secondaryColor,
                inactiveColor: Colors.white.changeOpacity(0.5),
                activeTextColor: Colors.white,
                inactiveTextColor: Colors.white.changeOpacity(0.7),
                onStepTapped: (step) {
                  if (step + 1 < _currentStep) {
                    setState(() {
                      _currentStep = step + 1;
                    });
                  }
                },
              ),
              30.height,
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: _buildStepContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      default:
        return _buildStep1();
    }
  }

  // Step 1: Enter Email
  Widget _buildStep1() {
    return Column(
      key: const ValueKey('step1'),
      children: [
        _buildHeader(
          icon: Icons.email_outlined,
          title: AppTR.t.forgotPassword,
          subtitle: AppTR.t.enterEmailResetPassword,
        ),
        TextInputField(
          controller: emailController,
          hintText: AppTR.t.emailAddress,
          inputType: TextInputType.emailAddress,
          inputAction: TextInputAction.done,
          prefixImage: Icon(
            Icons.email_outlined,
            color: Colors.white.changeOpacity(0.7),
          ),
        ),
        24.height,
        CustomElevatedButton(
          buttonName: AppTR.t.sendRecoveryLink,
          isLoading: isLoading,
          backgroundColor: AppColor.secondaryColor,
          borderSide: AppColor.secondaryColor,
          onPressed: _handleStep1,
        ),
      ],
    );
  }

  // Step 2: Verify Code
  Widget _buildStep2() {
    return Column(
      key: const ValueKey('step2'),
      children: [
        _buildHeader(
          icon: Icons.shield_moon_outlined,
          title: AppTR.t.verifyCode,
          subtitle: AppTR.t.enterVerificationCode,
        ),
        PinCodeField(
          controller: codeController,
          onCompleted: (pin) {
            print('PIN Entered: $pin');
            _handleStep2();
          },
        ),
        24.height,
        CustomElevatedButton(
          buttonName: AppTR.t.submit,
          isLoading: isLoading,
          backgroundColor: AppColor.secondaryColor,
          borderSide: AppColor.secondaryColor,
          onPressed: _handleStep2,
        ),
      ],
    );
  }

  // Step 3: Reset Password
  Widget _buildStep3() {
    return Column(
      key: const ValueKey('step3'),
      children: [
        _buildHeader(
          icon: Icons.lock_reset_rounded,
          title: AppTR.t.resetPassword,
          subtitle: AppTR.t.createNewPassword,
        ),
        TextInputField(
          controller: newPasswordController,
          hintText: AppTR.t.newPassword,
          obscure: true,
          prefixImage: Icon(
            Icons.lock_outline,
            color: Colors.white.changeOpacity(0.7),
          ),
        ),
        16.height,
        TextInputField(
          controller: confirmPasswordController,
          hintText: AppTR.t.confirmPassword,
          obscure: true,
          inputAction: TextInputAction.done,
          prefixImage: Icon(
            Icons.lock_outline,
            color: Colors.white.changeOpacity(0.7),
          ),
        ),
        24.height,
        CustomElevatedButton(
          buttonName: AppTR.t.resetPassword,
          isLoading: isLoading,
          backgroundColor: AppColor.secondaryColor,
          borderSide: AppColor.secondaryColor,
          onPressed: _handleStep3,
        ),
      ],
    );
  }

  Widget _buildHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white.changeOpacity(0.9), size: 50.sp),
        20.height,
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22.sp,
          ),
          textAlign: TextAlign.center,
        ),
        12.height,
        Text(
          subtitle,
          style: TextStyle(
            color: Colors.white.changeOpacity(0.85),
            fontSize: 15.sp,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        24.height,
      ],
    );
  }

  Future<void> _handleStep1() async {
    if (checkEmail(email: emailController.text, message: AppTR.t.emailEmpty)) {
      setState(() => isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        isLoading = false;
        _currentStep = 2;
      });
      //  SnackBarHelper.showSnackBar(message: AppTR.t.passwordRecoveryLinkSent, error: false);
    }
  }

  Future<void> _handleStep2() async {
    if (checkText(text: codeController.text, message: AppTR.t.codeEmpty)) {
      setState(() => isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        isLoading = false;
        _currentStep = 3;
      });
      SnackBarHelper.showSnackBar(message: AppTR.t.codeVerified, error: false);
    }
  }

  Future<void> _handleStep3() async {
    if (checkText(
          text: newPasswordController.text,
          message: AppTR.t.passwordEmpty,
        ) &&
        checkPasswords(
          pass1: newPasswordController.text,
          pass2: confirmPasswordController.text,
          emptyMessage: AppTR.t.passwordEmpty,
          mismatchMessage: AppTR.t.passwordsDoNotMatch,
        )) {
      setState(() => isLoading = true);
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => isLoading = false);
      }

      //   SnackBarHelper.showSnackBar(message: AppTR.t.passwordResetSuccess, error: false);

      await Future.delayed(const Duration(milliseconds: 1500));
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }
}
