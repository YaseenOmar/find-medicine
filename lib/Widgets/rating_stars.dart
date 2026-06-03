import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingStars extends StatefulWidget {
  final double rating;
  final int totalReviews;
  final double starSize;
  final bool showReviews;
  const RatingStars({
    super.key,
    required this.rating,
    required this.totalReviews,
    this.starSize = 20, // default
    this.showReviews = true, // إخفاء النص عند الحاجة
  });

  @override
  State<RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _starAnimations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _starAnimations = List.generate(
      5,
      (index) => CurvedAnimation(
        parent: _controller,
        curve: Interval(index * 0.15, 1, curve: Curves.easeOutBack),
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
    int fullStars = widget.rating.floor();
    bool hasHalfStar = (widget.rating - fullStars) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          IconData icon;

          if (index < fullStars) {
            icon = Icons.star;
          } else if (index == fullStars && hasHalfStar) {
            icon = Icons.star_half;
          } else {
            icon = Icons.star_border;
          }

          return ScaleTransition(
            scale: _starAnimations[index],
            child: FadeTransition(
              opacity: _starAnimations[index],
              child: Icon(
                icon,
                color: index < fullStars || (index == fullStars && hasHalfStar)
                    ? Colors.amber
                    : AppColor.secondaryColor,
                size: widget.starSize.sp,
              ),
            ),
          );
        }),

        6.width,

        // عدد التقييمات
        if (widget.showReviews)
          FadeTransition(
            opacity: _controller,
            child: Text(
              "(${widget.totalReviews} ${AppTR.t.reviews})",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColor.secondaryColor,
              ),
            ),
          ),
      ],
    );
  }
}
