import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MostSoldBannerCard extends StatefulWidget {
  const MostSoldBannerCard({super.key});

  @override
  State<MostSoldBannerCard> createState() => _MostSoldBannerCardState();
}

class _MostSoldBannerCardState extends State<MostSoldBannerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _textOpacity, _imageOpacity, _imageScale;
  late Animation<Offset> _textSlide, _imageSlide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _textOpacity = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween(begin: const Offset(-0.2, 0.0), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(0.0, 0.7, curve: Curves.easeOut),
          ),
        );

    _imageOpacity = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    _imageSlide = Tween(begin: const Offset(0.3, 0.0), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(0.4, 1.0, curve: Curves.easeOut),
          ),
        );
    _imageScale = Tween(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.4, 1.0, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      elevation: 6,
      shadowColor: AppColor.primaryColor.changeOpacity(0.4),
      child: Container(
        height: 170.h,
        decoration: BoxDecoration(gradient: AppStyles.warmPrimaryGradient()),
        child: Stack(
          children: [
            Positioned(
              top: -20,
              right: -50,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white.changeOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: FadeTransition(
                      opacity: _textOpacity,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppTR.t.discountBannerTitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColor.textColor.changeOpacity(0.85),
                                height: 1.3,
                              ),
                            ),
                            16.height,
                            ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor.secondaryColor,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 8.h,
                                ),
                              ),
                              icon: Text(
                                AppTR.t.shopNow,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              label: Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 1),

                  Expanded(
                    flex: 5,
                    child: SlideTransition(
                      position: _imageSlide,
                      child: FadeTransition(
                        opacity: _imageOpacity,
                        child: ScaleTransition(
                          scale: _imageScale,

                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.changeOpacity(0.5),
                              boxShadow: AppStyles.primaryShadow(),
                            ),
                            child: Center(
                              child: AppAssetHelper.cachedImage(
                                medecineImage,
                                height: 120.h,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
