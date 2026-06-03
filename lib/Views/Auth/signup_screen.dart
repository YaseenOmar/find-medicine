import 'dart:ui';
import 'package:find_medicine/API/Controllers/auth_api_controller.dart';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/auth_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/data_checker.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with TickerProviderStateMixin, DataChecker, SnackBarHelper {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController birthController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  // Animation Controllers
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // State variables
  bool agreeToTerms = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    firstNameController = .new();
    lastNameController = .new();
    birthController = .new();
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
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    birthController.dispose();
    emailController.dispose();
    passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          AppTR.t.signup,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 24.sp,
          ),
        ),
        6.height,
        Text(
          AppTR.t.welcomeDescription,
          style: TextStyle(
            color: color.changeOpacity(0.8),
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
        ),
        24.height,
        Row(
          children: [
            Expanded(
              child: TextInputField(
                label: AppTR.t.firstName,
                controller: firstNameController,
                hintText: AppTR.t.firstName,
                inputType: TextInputType.text,
                inputAction: TextInputAction.next,
              ),
            ),
            12.width,
            Expanded(
              child: TextInputField(
                label: AppTR.t.lastName,
                controller: lastNameController,
                hintText: AppTR.t.lastName,
                inputType: TextInputType.text,
                inputAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        12.height,
        TextInputField(
          label: AppTR.t.birthDate,
          controller: birthController,
          hintText: "dd/mm/yyyy",
          prefixImage: Icon(
            Icons.calendar_month_outlined,
            color: color.changeOpacity(0.7),
          ),
          onTapField: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              birthController.text =
                  "${picked.day}/${picked.month}/${picked.year}";
            }
          },
        ),
        12.height,
        TextInputField(
          label: AppTR.t.emailAddress,
          controller: emailController,
          hintText: AppTR.t.emailAddress,
          inputType: TextInputType.emailAddress,
          inputAction: TextInputAction.next,
        ),
        12.height,
        TextInputField(
          label: AppTR.t.password,
          controller: passwordController,
          hintText: "••••••••",
          obscure: true,
          inputAction: TextInputAction.done,
        ),
        10.height,
        Row(
          children: [
            Checkbox.adaptive(
              value: agreeToTerms,
              activeColor: AppColor.secondaryColor,
              checkColor: Colors.white,
              onChanged: (value) {
                setState(() {
                  agreeToTerms = value!;
                });
              },
            ),
            Text(AppTR.t.agreeToTerms, style: const TextStyle(color: color)),
          ],
        ),
        20.height,
        CustomElevatedButton(
          buttonName: AppTR.t.signup,
          isLoading: isLoading,
          width: double.infinity,
          height: 52.h,
          backgroundColor: AppColor.secondaryColor,
          borderSide: AppColor.secondaryColor,
          onPressed: () async => await performRegister(),
        ),
        20.height,
        Align(
          alignment: Alignment.center,
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                color: color.changeOpacity(0.8),
                fontSize: 14.sp,
              ),
              children: [
                TextSpan(text: AppTR.t.already_have_account),
                TextSpan(
                  text: AppTR.t.login,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      NavigatorHelper.jump(
                        to: () => const LoginScreen(),
                        replace: true,
                      );
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> performRegister() async {
    if (_checkData()) {
      await register();
    }
  }

  Future<void> register() async {
    if (!mounted) return;

    setState(() => isLoading = true);

    try {
      final signup = Get.find<AuthController>();

      final String firstName = firstNameController.text.trim();
      final String lastName = lastNameController.text.trim();
      final String email = emailController.text.trim();
      final String password = passwordController.text.trim();

      /// 🔄 تحويل تاريخ الميلاد لصيغة API
      final parts = birthController.text.split('/');
      final birthDate =
          '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';

      final String? fcmToken = SharedPreferencesController.instance.fcm;

      /// 📡 Call API
      final response = await AuthApiController().register(
        firstName,
        lastName,
        email,
        password,

        birthDate,
        fcmToken ?? "",
      );

      if (response == null) return;

      /// 🔐 حفظ التوكن بشكل آمن
      await signup.login(response.token!);

      /// 👤 حفظ المستخدم (غير حساس)
      await signup.saveUser(response.user!);

      /// 📧 Remember Me → Email فقط
      // await SharedPreferencesController.instance.setRememberMe(email, true);

      /// ✅ Success Dialog
      // SnackBarHelper.showSnackBar(
      //   message: AppTR.t.signupSuccess,
      //   error: false,
      // );

      /// 🚀 Navigate
      NavigatorHelper.jump(to: () => const LoginScreen(), replace: true);
    } catch (e, st) {
      debugPrint('🔥 REGISTER ERROR: $e');
      debugPrintStack(stackTrace: st);

      // SnackBarHelper.showSnackBar(
      //   message: AppTR.t.somethingWentWrong,
      //   error: true,
      // );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  bool _checkData() {
    if (!checkText(
      text: firstNameController.text,
      message: AppTR.t.firstNameEmpty,
    )) {
      return false;
    }
    if (!checkText(
      text: lastNameController.text,
      message: AppTR.t.lastNameEmpty,
    )) {
      return false;
    }
    if (!checkText(
      text: birthController.text,
      message: AppTR.t.birthDateEmpty,
    )) {
      return false;
    }
    if (!checkEmail(email: emailController.text, message: AppTR.t.emailEmpty)) {
      return false;
    }
    if (!checkText(
      text: passwordController.text,
      message: AppTR.t.passwordEmpty,
    )) {
      return false;
    }
    if (!agreeToTerms) {
      SnackBarHelper.showSnackBar(message: AppTR.t.termsNotAgreed, error: true);
      return false;
    }
    return true;
  }
}
