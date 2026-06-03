import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/app_bottom_sheet.dart';
import 'package:find_medicine/Helpers/app_url_launcher.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/consultation_booking.dart';
import 'package:find_medicine/Widgets/animated_back_button.dart';
import 'package:find_medicine/Widgets/build_info_row.dart';
import 'package:find_medicine/Widgets/expandable_text_with_divider.dart';
import 'package:find_medicine/Widgets/iInfo_tile.dart';
import 'package:find_medicine/Widgets/phone_action_bottom_sheet.dart';
import 'package:find_medicine/Widgets/rating_stars.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  final doctor = {
    "experience": 10,
    "patientCount": 5000, // عدد المرضى (مثال)
    "rating": 4.8,
    "reviewsCount": 215,
    "about":
        "د. لينا راشد أخصائي باطنية بخبرة تزيد عن 10 سنوات في علاج الأمراض المزمنة والوقاية من الأمراض. حصلت على شهادتها من جامعة فلسطين وعملت في عدة مستشفيات مرموقة. معروفة بتفانيها في تقديم أفضل رعاية صحية للمرضى.",
    "services": [
      "علاج السكري",
      "أمراض القلب",
      "مشاكل الجهاز الهضمي",
      "الفحص الدوري الشامل",
    ],
    "workingHours": [
      {"day": "السبت - الأربعاء", "time": "08:00 ص - 03:00 م"},
      {"day": "الخميس", "time": "09:00 ص - 01:00 م"},
    ],
    "reviews": [
      {
        "name": "أحمد خليل",
        "rating": 5.0,
        "comment": "طبيبة ممتازة جداً، شرحت لي حالتي بالتفصيل.",
      },
      {
        "name": "فاطمة علي",
        "rating": 4.5,
        "comment": "تجربة جيدة، العيادة نظيفة والانتظار لم يكن طويلاً.",
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.h,
            pinned: true,
            stretch: true,
            backgroundColor: AppColor.primaryColor,
            leading: Padding(
              padding: EdgeInsetsDirectional.only(start: 12.w),
              child: const AnimatedBackButton(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "د. لينا راشد",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16.sp,
                ),
              ),
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                   DecoratedBox(
                    decoration: BoxDecoration(
                      gradient:  AppStyles.warmPrimaryGradient(),
                    ),
                  ),
                  AppAssetHelper.cachedImage(doctorImage),


                ],
              ),
            ),
            actions: [
              PopupMenuButton<int>(
                icon: Icon(Icons.more_vert,color: Colors.white,),
                onSelected: (value) {
                  switch (value) {
                    case 0:
                      AppUrlLauncher.openEmail('dr.lina@example.com');
                      break;
                    case 1:
                      AppBottomSheet.show(
                        child: PhoneActionBottomSheet(phone: '+97059000000'),
                      );
                      break;
                    case 2:
                      AppUrlLauncher.openMap('مستشفى الشفاء، غزة');
                      break;
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 0,
                    child: InfoTile(
                      icon: Icons.email,
                      title: AppTR.t.emailAddress,
                    ),
                  ),
                  PopupMenuItem(
                    value: 1,
                    child: InfoTile(icon: Icons.phone, title: AppTR.t.phone_number),
                  ),
                  PopupMenuItem(
                    value: 2,
                    child: InfoTile(icon: Icons.location_on, title: AppTR.t.hospital),
                  ),
                ],
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "أخصائي باطنية",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  8.height,
                  RatingStars(
                    rating: doctor["rating"] as double,
                    totalReviews: doctor["reviewsCount"] as int,
                  ),
                  20.height,

                  _buildStatsRow(),
                  24.height,

                  TitleText(title: AppTR.t.doctor_bio),
                  10.height,
                  ExpandableTextWithDivider(text: doctor["about"] as String),
                  24.height,

                  TitleText(title: AppTR.t.servicesProvided),
                  10.height,
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: (doctor["services"] as List<String>)
                        .map(
                          (service) => Chip(
                            label: Text(service),
                            backgroundColor: AppColor.primaryColor
                                .changeOpacity(0.1),

                            labelStyle: TextStyle(
                              fontSize: 16.sp,
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.w400,
                            ),
                            side: BorderSide.none,
                          ),
                        )
                        .toList(),
                  ),
                  24.height,
                  TitleText(title: AppTR.t.working_hours),
                  10.height,
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      children:
                          (doctor["workingHours"] as List<Map<String, String>>)
                              .map(
                                (item) => Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.r),
                                  child: BuildInfoRow(
                                    title: item['day']!,
                                    value: item['time']!,
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                  24.height,

                  TitleText(title: AppTR.t.patientsReviews),
                  10.height,
                  _buildReviews(),

                  80.height,
                ],
              ),
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => NavigatorHelper.jump(to: () => ConsultationBooking()),
        label: Text(
          AppTR.t.book_consultation,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        icon: const Icon(Icons.calendar_today),
        backgroundColor: AppColor.primaryColor,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatCard(
          AppTR.t.patients,
          "+${(doctor['patientCount'] as int) ~/ 1000} ألف",
          Icons.people,
        ),
        _buildStatCard(
          AppTR.t.experience,
          "+${doctor['experience']} سنة",
          Icons.military_tech,
        ),
        _buildStatCard(AppTR.t.rating, "${doctor['rating']}", Icons.star),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25.r,
          backgroundColor: AppColor.primaryColor.changeOpacity(0.1),
          child: Icon(icon, color: AppColor.primaryColor, size: 24.sp),
        ),
        8.height,
        Text(
          value,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        4.height,
        Text(
          title,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildReviews() {
    return Column(
      children: (doctor["reviews"] as List<Map<String, dynamic>>)
          .map(
            (review) => Padding(
              padding: EdgeInsets.only(bottom: 12.r),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    child: Text(review['name'].substring(0, 1)),
                  ),
                  12.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          review['name'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        RatingStars(
                          rating: review['rating'],
                          totalReviews: 0,
                          showReviews: false,
                          starSize: 14.sp,
                        ),
                        4.height,
                        Text(
                          review['comment'],
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
