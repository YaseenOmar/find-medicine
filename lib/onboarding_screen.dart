import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:find_medicine/Views/Auth/login_screen.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:find_medicine/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageModel {
  final String title;
  final String description;
  final String image;
  final Color bgColor;
  final Color textColor;

  OnboardingPageModel({
    required this.title,
    required this.description,
    required this.image,
    required this.bgColor,
    this.textColor = Colors.white,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageModel> _slides = [
    OnboardingPageModel(
      title: AppTR.t.intro_title_1,
      description: AppTR.t.intro_desc_1,
      image: Assets.imagesIntro1,
      bgColor: AppColor.primaryColor,
    ),
    OnboardingPageModel(
      title: AppTR.t.intro_title_2,
      description: AppTR.t.intro_desc_2,
      image: Assets.imagesIntro2,
      bgColor: const Color(0xff1eb090),
    ),
    OnboardingPageModel(
      title: AppTR.t.intro_title_3,
      description: AppTR.t.intro_desc_3,
      image: Assets.imagesIntro3,
      bgColor: AppColor.secondaryColor,
    ),
    OnboardingPageModel(
      title: AppTR.t.intro_title_4,
      description: AppTR.t.intro_desc_4,
      image: Assets.imagesIntro4,
      bgColor: const Color(0xFF2C3E50),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final SharedPreferencesController _storage =
      SharedPreferencesController.instance;

  void _onNext() async {
    if (_currentPage == _slides.length - 1) {
      await _storage.setOnboardingSeen(true);
      NavigatorHelper.jump(to: () => const WelcomeScreen(), replace: true);
    } else {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onSkip() async {
    await _storage.setOnboardingSeen(true);
    NavigatorHelper.jump(to: () => const LoginScreen(), replace: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: _slides[_currentPage].bgColor,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = _slides[index];
                    return Column(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 48.w,
                              vertical: 24.h,
                            ),
                            child: Image.asset(item.image),
                          ),
                        ),

                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w700,
                                    color: item.textColor,
                                  ),
                                ),
                                16.height,
                                Text(
                                  item.description,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    color: item.textColor.changeOpacity(0.8),
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _slides.map((item) {
                  int index = _slides.indexOf(item);
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: _currentPage == index ? 25.w : 8.w,
                    height: 8.h,
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(
                height: 100.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white.changeOpacity(0.8),
                        ),
                        onPressed: _onSkip,
                        child: Text(
                          AppTR.t.skip,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _onNext,
                        child: Row(
                          children: [
                            Text(
                              _currentPage == _slides.length - 1
                                  ? AppTR.t.get_started
                                  : AppTR.t.next,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            8.width,
                            Icon(
                              _currentPage == _slides.length - 1
                                  ? Icons.check_circle
                                  : Icons.arrow_forward_ios_rounded,
                              size: 20.sp,
                            ),
                          ],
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
