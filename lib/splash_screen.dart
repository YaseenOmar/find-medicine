import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:find_medicine/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  final SharedPreferencesController _storage =
      SharedPreferencesController.instance;

  Future<void> navigate() async {
    await Future.delayed(const Duration(seconds: 3));

    final bool hasSeenOnboarding = _storage.hasSeenOnboarding;

    if (!hasSeenOnboarding) {
      /// أول مرة
      NavigatorHelper.jump(to: () => const OnboardingScreen(), replace: true);
    } else {
      /// شاف الـ onboarding قبل هيك
      NavigatorHelper.jump(to: () => const LoginScreen(), replace: true);
    }
  }

  Future<void> _init() async {
    await navigate();
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Animation for scaling and fading the logo and texts
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // Start the animation
    _controller.forward();
    //
    _init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppStyles.warmPrimaryGradient()),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Lottie.asset(
                    Assets.lottieMedicalShield,
                    width: 200,
                    height: 200,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              24.height,
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(0, 0.5),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: _controller,
                          curve: Curves.easeOut,
                        ),
                      ),
                  child: Column(
                    children: [
                      Text(
                        AppTR.t.medicine,
                        style: TextStyle(
                          fontSize: 36.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              color: Colors.black.changeOpacity(0.15),
                              offset: const Offset(0, 4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                      8.height,
                      Text(
                        AppTR.t.digitalHealthGateway,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.changeOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
