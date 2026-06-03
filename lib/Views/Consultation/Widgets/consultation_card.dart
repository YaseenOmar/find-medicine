import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/app_bottom_sheet.dart';
import 'package:find_medicine/Helpers/dialog_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/prescription_screen.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/iInfo_tile.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ConsultationCard extends StatelessWidget {
  final Consultation consultation;

  const ConsultationCard({super.key, required this.consultation});

  @override
  Widget build(BuildContext context) {
    final status = consultation.status;
    final actionButtons = status.actionButtons;
    final statusColor = status.color;
    final statusTitle = status.title;

    return Container(
      decoration: BoxDecoration(
        color: AppColor.lightScaffoldColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: AppStyles.primaryShadow(),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 8.w, color: statusColor),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppAssetHelper.cachedDecorationImage(
                            consultation.doctorImage,
                            borderRadius: BorderRadius.circular(12.r),
                            height: 55.h,
                            width: 55.w,
                          ),
                          12.width,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  consultation.doctorName,
                                  style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.textColor,
                                  ),
                                ),
                                4.height,
                                Text(
                                  consultation.doctorSpecialty,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColor.textColor.changeOpacity(
                                      0.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Chip(
                            label: Text(statusTitle),
                            backgroundColor: statusColor.changeOpacity(0.1),

                            labelStyle: TextStyle(
                              fontSize: 14.sp,
                              color: statusColor,
                              fontWeight: FontWeight.w400,
                            ),
                            side: BorderSide.none,
                          ),
                        ],
                      ),
                      const Divider(height: 24),

                      // -- قسم معلومات الموعد --
                      InfoTile(
                        icon: Icons.calendar_today_outlined,
                        title: "التاريخ",
                        subTitle: DateFormat(
                          'EEEE, d MMMM yyyy',
                          'ar',
                        ).format(consultation.date),
                      ),
                      InfoTile(
                        icon: Icons.access_time_outlined,
                        title: "الوقت",
                        subTitle: consultation.time,
                      ),

                      // -- قسم الأزرار (يظهر فقط عند وجود أزرار) --
                      if (actionButtons.isNotEmpty) ...[
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: actionButtons,
                        ),
                      ],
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

class CancelButton extends StatelessWidget {
  const CancelButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        DialogHelper.showCustomDialog(
          title: AppTR.t.cancel_confirmation,
          content: Text(
            "هل أنت متأكد أنك تريد الغاء الاستشارة؟",
            textAlign: TextAlign.center,
          ),
          confirmText: AppTR.t.cancel,
          confirmHeight: 36.h,
          onConfirm: () async {
            ///TODO كود الإلغاء
            Get.back();
          },
        );
      },
      style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
      child:  Text(AppTR.t.cancel),
    );
  }
}

class JoinNowButton extends StatelessWidget {
  const JoinNowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomElevatedButton(
      buttonName: AppTR.t.join_now,
      onPressed: () {},
      backgroundColor: AppColor.secondaryColor,
      borderSide: AppColor.secondaryColor,
      width: 100.w,
      height: 38.h,
      radius: 30.r,
    );
  }
}

class ViewPrescriptionButton extends StatelessWidget {
  const ViewPrescriptionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () =>
          NavigatorHelper.jump(to: () => const PrescriptionScreen()),
      style: TextButton.styleFrom(foregroundColor: AppColor.secondaryColor),
      child:  Text(AppTR.t.view_prescription),
    );
  }
}

class RateDoctorButton extends StatefulWidget {
  const RateDoctorButton({super.key});

  @override
  State<RateDoctorButton> createState() => _RateDoctorButtonState();
}

class _RateDoctorButtonState extends State<RateDoctorButton> {
  late TextEditingController commentController;

  @override
  void initState() {
    super.initState();
    commentController = .new();
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomElevatedButton(
      onPressed: () async => await showRatingBottomSheet(),
      buttonName: AppTR.t.rate_doctor,
      width: 130.w,
      height: 38.h,
      radius: 30.r,
    );
  }

  double currentRating = 3.0;
  Future<void> showRatingBottomSheet() async {
    AppBottomSheet.show(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              AppTR.t.doctor_rating_question,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            12.height,

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < currentRating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 32,
                  ),
                  onPressed: () {
                    setState(() {
                      currentRating = index + 1.0;
                    });
                  },
                );
              }),
            ),
            16.height,

            TextField(
              controller: commentController,
              decoration:  InputDecoration(
                hintText: AppTR.t.experience_optional,
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            20.height,

            CustomElevatedButton(
              buttonName:AppTR.t.submit_rating,
              onPressed: () {
                Get.back();

                ///
              },
            ),

            20.height,
          ],
        ),
      ),
    );
  }
}

class BookAgainButton extends StatelessWidget {
  final VoidCallback onPressed;
  const BookAgainButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.secondaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child:  Text(AppTR.t.book_again),
    );
  }
}
