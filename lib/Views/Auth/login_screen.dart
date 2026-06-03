import 'dart:ui';
import 'package:find_medicine/API/Controllers/auth_api_controller.dart';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/auth_controller.dart';
import 'package:find_medicine/Controllers/lang_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/data_checker.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/Views/Auth/forgot_password_screen.dart';
import 'package:find_medicine/Views/Auth/signup_screen.dart';
import 'package:find_medicine/bottom_navigat_bar.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/flag_switch.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin, DataChecker {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  bool isLoading = false;
  bool rememberMe = false;

  @override
  void initState() {
    super.initState();
    emailController = .new();
    passwordController = .new();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();

    // 🔑 Load remembered email & checkbox
    _loadRememberedEmail();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LangController>(
      builder: (langController) {
        return Scaffold(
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
                    Lottie.asset(Assets.lottieHeartbeat, height: 100.h),
                    12.height,
                    Text(
                      AppTR.t.medicine,
                      style: TextStyle(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(
                            color: Colors.black.changeOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                    ),
                    40.height,

                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: buildGlassContainer(context, langController),
                    ),
                    40.height,
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildGlassContainer(
    BuildContext context,
    LangController langController,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.changeOpacity(0.15),
            borderRadius: BorderRadius.circular(25.r),
            border: Border.all(
              color: Colors.white.changeOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTR.t.login,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.sp,
                    ),
                  ),
                  FlagSwitch(
                    value: langController.lang == 'en',
                    onToggle: (newValue) {
                      langController.setLanguage(newValue ? 'en' : 'ar');
                    },

                    leftFlag: Assets.iconsUs,
                    rightFlag: Assets.iconsOman,
                    leftLabel: "AR",
                    rightLabel: "EN",
                  ),
                ],
              ),
              Text(
                AppTR.t.appDescription,
                style: TextStyle(
                  color: Colors.white.changeOpacity(0.8),
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                ),
              ),
              20.height,

              TextInputField(
                label: AppTR.t.emailAddress,
                controller: emailController,
                hintText: AppTR.t.emailAddress,
                inputType: TextInputType.emailAddress,
                inputAction: TextInputAction.next,
              ),
              16.height,

              TextInputField(
                label: AppTR.t.password,
                controller: passwordController,
                hintText: "••••••••",
                obscure: true,
                inputAction: TextInputAction.done,
                onSubmit: (_) async => await performLogin(),
              ),
              10.height,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox.adaptive(
                        value: rememberMe,
                        onChanged: (value) =>
                            setState(() => rememberMe = value!),
                        activeColor: AppColor.secondaryColor,
                        checkColor: Colors.white,
                      ),
                      Text(
                        AppTR.t.rememberMe,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () =>
                        NavigatorHelper.jump(to: () => ForgotPasswordScreen()),
                    child: Text(
                      "${AppTR.t.forgotPassword}?",
                      style: TextStyle(
                        color: Colors.white.changeOpacity(0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              20.height,
              CustomElevatedButton(
                buttonName: AppTR.t.login,
                isLoading: isLoading,
                width: double.infinity,
                height: 52.h,
                backgroundColor: AppColor.secondaryColor,
                borderSide: AppColor.secondaryColor,

                onPressed: () async => await performLogin(),
              ),

              20.height,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${AppTR.t.noAccount}  ",
                    style: TextStyle(
                      color: Colors.white.changeOpacity(0.8),
                      fontSize: 14.sp,
                    ),
                  ),
                  InkWell(
                    onTap: () => NavigatorHelper.jump(to: () => SignupScreen()),
                    child: Text(
                      AppTR.t.signup,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> performLogin() async {
    if (_checkData()) {
      await login();
    }
  }

  Future<void> _loadRememberedEmail() async {
    final sp = SharedPreferencesController.instance;
    final remembered = await sp.rememberedEmail; // البريد المخزن
    final rememberFlag = sp.rememberMe; // حالة checkbox

    if (remembered != null && rememberFlag) {
      emailController.text = remembered;
      setState(() => rememberMe = true);
    }
  }

  Future<void> login() async {
    setState(() => isLoading = true);

    try {
      // final auth = Get.find<AuthController>();
      //
      // final email = emailController.text.trim();
      // final password = passwordController.text.trim();
      //
      // final response = await AuthApiController().login(email, password);
      //
      // if (response == null) return;
      //
      // await auth.login(response.token!);
      // await auth.saveUser(response.user!);
      //
      // await SharedPreferencesController.instance.setRememberMe(
      //   email,
      //   rememberMe,
      // );

      NavigatorHelper.jump(to: () => const BottomNavigateBar(), replace: true);
    } finally {
      setState(() => isLoading = false);
    }
  }

  bool _checkData() {
    if (!checkEmail(email: emailController.text, message: AppTR.t.emailEmpty)) {
      return false;
    }
    if (!checkText(
      text: passwordController.text,
      message: AppTR.t.passwordEmpty,
    )) {
      return false;
    }
    return true;
  }
}
