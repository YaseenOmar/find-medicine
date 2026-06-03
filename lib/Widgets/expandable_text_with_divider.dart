import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ExpandableTextWithDivider extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final int maxLines;

  const ExpandableTextWithDivider({
    super.key,
    required this.text,
    this.style,
    this.maxLines = 3,
  });

  @override
  State<ExpandableTextWithDivider> createState() =>
      _ExpandableTextWithDividerState();
}

class _ExpandableTextWithDividerState extends State<ExpandableTextWithDivider>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  bool canExpand = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        /// فحص هل النص يتجاوز maxLines
        final span = TextSpan(text: widget.text, style: widget.style);
        final tp = TextPainter(
          text: span,
          maxLines: widget.maxLines,
          textDirection: TextDirection.rtl,
        )..layout(maxWidth: constraints.maxWidth);

        canExpand = tp.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// النص مع أنيميشن الحجم
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: ConstrainedBox(
                constraints: isExpanded
                    ? const BoxConstraints()
                    : BoxConstraints(maxHeight: widget.maxLines * 20.sp),
                child: Text(
                  widget.text,
                  style:
                      widget.style ??
                      TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color:  Get.theme.colorScheme.subTitle,
                      ),
                  overflow: isExpanded
                      ? TextOverflow.visible
                      : TextOverflow.fade,
                ),
              ),
            ),

            6.height,

            /// السهم + الفواصل (فقط إذا يمكن التوسعة)
            if (canExpand)
              InkWell(
                onTap: () => setState(() => isExpanded = !isExpanded),
                child: Row(
                  children: [
                    /// فاصل يسار
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 1.h,
                        color: isExpanded
                            ? Get.theme.colorScheme.subTitle
                            :  Get.theme.colorScheme.subTitle.changeOpacity(0.4),
                      ),
                    ),

                    /// السهم
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color:  Get.theme.colorScheme.subTitle,
                        size: 26.sp,
                      ),
                    ),

                    /// فاصل يمين
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 1.h,
                        color: isExpanded
                            ?  Get.theme.colorScheme.subTitle
                            :  Get.theme.colorScheme.subTitle.changeOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
