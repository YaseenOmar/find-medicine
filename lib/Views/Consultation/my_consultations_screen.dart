import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/Widgets/consultation_card.dart';
import 'package:find_medicine/Views/Consultation/all_doctors_screen.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyConsultationsScreen extends StatefulWidget {
  const MyConsultationsScreen({super.key});

  @override
  State<MyConsultationsScreen> createState() => _MyConsultationsScreenState();
}

class _MyConsultationsScreenState extends State<MyConsultationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Consultation> _allConsultations = [
    // Upcoming
    Consultation(
        doctorName: "د. لينا راشد", doctorSpecialty: "أخصائي باطنية",
        doctorImage: "https://images.unsplash.com/photo-1559839734-2b71ea197ec2?q=80&w=2940&auto=format&fit=crop",
        date: DateTime.parse("2026-02-15"), time: "11:00 صباحاً",
        status: ConsultationStatus.upcoming, internalStatus: "confirmed"),
    // Completed
    Consultation(
        doctorName: "د. سارة وليد", doctorSpecialty: "طبيبة جلدية",
        doctorImage: "https://images.unsplash.com/photo-1622253692010-333f2da6031d?q=80&w=3164&auto=format&fit=crop",
        date: DateTime.parse("2026-01-05"), time: "10:00 صباحاً",
        status: ConsultationStatus.completed),
    // Canceled
    Consultation(
        doctorName: "د. أحمد المصري", doctorSpecialty: "طبيب أطفال",
        doctorImage: "https://images.unsplash.com/photo-1537368910025-700350fe46c7?q=80&w=2940&auto=format&fit=crop",
        date: DateTime.parse("2026-02-20"), time: "01:00 مساءً",
        status: ConsultationStatus.canceled),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: ConsultationStatus.values.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Consultation> _getConsultationsForStatus(ConsultationStatus status) {
    return _allConsultations.where((c) => c.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTR.t.myConsultations, style: TextStyle(fontWeight: FontWeight.bold, color: AppColor.textColor)),
        backgroundColor: AppColor.lightScaffoldColor,
        elevation: 0.8,
        shadowColor: AppColor.borderColor,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColor.secondaryColor,
          unselectedLabelColor: AppColor.textColor.changeOpacity(0.5),
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(width: 3.0, color: AppColor.secondaryColor),
            insets: EdgeInsets.symmetric(horizontal: 16.w),
          ),
          labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
          tabs: ConsultationStatus.values.map((status) => Tab(text: status.title)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,

        children: ConsultationStatus.values.map((status) {
          final consultations = _getConsultationsForStatus(status);
          return _buildConsultationsList(consultations, status);
        }).toList(),
      ),
    );
  }

  Widget _buildConsultationsList(List<Consultation> consultations, ConsultationStatus status) {
    if (consultations.isEmpty) {
      return _buildEmptyState(status);
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      itemCount: consultations.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: ConsultationCard(consultation: consultations[index]),
        );
      },
    );
  }


  Widget _buildEmptyState(ConsultationStatus status) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(status.icon, size: 80.sp, color: Colors.grey.shade300),
          20.height,
          Text(status.emptyMessage, style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade600)),
          20.height,
          if (status == ConsultationStatus.upcoming)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.secondaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child:  Text(AppTR.t.searchDoctor),
              onPressed: () => NavigatorHelper.jump(to: () => AllDoctorsScreen()),
            ),
        ],
      ),
    );
  }
}
