import 'dart:io';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Consts/temp.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_asset_helper.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/Widgets/medical_reports_picker.dart';
import 'package:find_medicine/bottom_navigat_bar.dart';
import 'package:find_medicine/success_screen.dart';
import 'package:find_medicine/Widgets/build_info_card.dart';
import 'package:find_medicine/Widgets/build_stepper.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/Widgets/title_text.dart';
import 'package:find_medicine/Widgets/yes_no_radio.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ConsultationBooking extends StatefulWidget {
  const ConsultationBooking({super.key});

  @override
  State<ConsultationBooking> createState() => _ConsultationBookingState();
}

class _ConsultationBookingState extends State<ConsultationBooking> {
  bool isLoading = false;
  DateTime? selectedDate;
  String? selectedTime;
  late DateTime _focusedDay;
  List<File> medicalReports = [];
  int currentStep = 1; // 1 => المرحلة الأولى, 2 => المرحلة الثانية

  late TextEditingController previousTreatmentController;
  late TextEditingController currentMedicationsController;
  late TextEditingController allergyDetailsController;
  SelectedDuration selectedDuration = SelectedDuration.days;

  @override
  void initState() {
    super.initState();
    previousTreatmentController = .new();
    currentMedicationsController = .new();
    allergyDetailsController = .new();
    _focusedDay = DateTime.now();

    /// ✅ initialize symptoms map
    for (final symptom in symptoms) {
      selectedSymptoms[symptom] = false;
    }
  }

  @override
  void dispose() {
    previousTreatmentController.dispose();
    currentMedicationsController.dispose();
    allergyDetailsController.dispose();
    super.dispose();
  }

  bool _isAvailableDay(DateTime day) {
    return availableTimes.containsKey(DateFormat('yyyy-MM-dd').format(day));
  }

  // مثال على الأوقات لكل يوم
  final Map<String, List<String>> availableTimes = {
    DateFormat('yyyy-MM-dd').format(DateTime.now()): [
      '09:00 صباحاً',
      '11:00 صباحاً',
      '02:00 مساءً',
    ],
    DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 1))): [
      '10:00 صباحاً',
      '01:00 مساءً',
      '03:00 مساءً',
    ],
    DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 6))): [
      '10:00 صباحاً',
      '12:00 صباحاً',
      '01:00 مساءً',
      '02:00 مساءً',
      '03:00 مساءً',
    ],
    DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 15))): [
      '12:00 صباحاً',
      '03:00 مساءً',
      '04:00 مساءً',
    ],
    DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 30))): [
      '12:00 صباحاً',
      '02:00 مساءً',
      '03:00 مساءً',
      '04:00 مساءً',
    ],

    DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 40))): [
      '12:00 صباحاً',
      '03:00 مساءً',
      '04:00 مساءً',
    ],
  };
  final List<String> symptoms = [
    'ألم',
    'دوخة',
    'حرارة',
    'تورم',
    'بدون أعراض (متابعة فقط)',
  ];

  final Map<String, bool> selectedSymptoms = {};

  bool visitedDoctorBefore = false;
  bool hasDrugAllergy = false;

  Future<void> _onBookingCompletedStep() async {
    setState(() => isLoading = true);
    try {
      //final request = ConsultationBookingRequest(
      //   date: selectedDate!,
      //   time: selectedTime!,
      //   symptoms: selectedSymptomsList,
      //   duration: selectedDuration.name, // days / weeks / months
      //   visitedDoctorBefore: visitedDoctorBefore,
      //   previousTreatment:  visitedDoctorBefore ? previousTreatmentController.text : null,
      //   currentMedications: currentMedicationsController.text,
      //   hasDrugAllergy: hasDrugAllergy,
      //   allergyDetails:hasDrugAllergy ? allergyDetailsController.text : null,
      //   files: medicalReports,
      // );

      NavigatorHelper.jump(
        to: () => SuccessScreen(
          title: AppTR.t.consultation_confirmed,
          subtitle:AppTR.t.consultation_received_message,
          buttonName: AppTR.t.goToHomeButton,
          onPressed: () => NavigatorHelper.jump(
            to: () => BottomNavigateBar(),
            replaceAll: true,
          ),
        ),
        replace: true,
      );
    } catch (e) {
     // SnackBarHelper.showSnackBar(message: "فشل حجز الاستشارة",error: true);
   print(e.toString());
    }
    setState(() => isLoading = false);
  }

  void _nextStep() {
    if (selectedDate == null || selectedTime == null) {
      SnackBarHelper.showSnackBar(
        message: AppTR.t.pleaseSelectDateTimeFirst,
        error: true,
      );
      return;
    }
    setState(() => currentStep = 2);
  }

  void _previousStep() {
    setState(() => currentStep = 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.book_consultation),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.height,
            BuildStepper(
              currentStep: currentStep,
              steps:  [AppTR.t.appointment, AppTR.t.details],
              activeColor: AppColor.secondaryColor,
              inactiveColor: Colors.grey.shade300,
              activeTextColor: Colors.white,
              inactiveTextColor: Colors.grey.shade600,
              onStepTapped: (index) {
                if (index == 0) {
                  _previousStep();
                }
              },
            ),
            16.height,
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  AppAssetHelper.cachedDecorationImage(
                    doctorImage,
                    borderRadius: BorderRadius.circular(12.r),
                    height: 60.h,
                    width: 60.w,
                    errorBuilder: Image.asset(Assets.imagesDoctor),
                  ),
                  12.width,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'د. لينا راشد',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'أخصائي باطنية',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            16.height,
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: currentStep == 1 ? _buildStepOne() : _buildStepTwo(),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
        color: Colors.white,
        child: CustomElevatedButton(
          buttonName: currentStep == 1 ? AppTR.t.next : AppTR.t.button_confirm_booking,
          isLoading: isLoading,
          onPressed: currentStep == 1 ? _nextStep : _onBookingCompletedStep,
        ),
      ),
    );
  }

  Widget _buildStepOne() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: TableCalendar(
              locale: Localizations.localeOf(context).languageCode,
              firstDay: DateTime.now(),
              lastDay: DateTime.now().add(const Duration(days: 90)),
              focusedDay: _focusedDay,

              calendarFormat: CalendarFormat.month,

              // ================= HEADER =================
              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                leftChevronIcon: Icon(Icons.chevron_left, size: 26.sp),
                rightChevronIcon: Icon(Icons.chevron_right, size: 26.sp),
                titleTextStyle: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),

              // ================= DAYS OF WEEK =================
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.subTitle,
                ),
                weekendStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.subTitle,
                ),
              ),

              // ================= ENABLE LOGIC =================
              enabledDayPredicate: (day) => _isAvailableDay(day),

              selectedDayPredicate: (day) =>
                  selectedDate != null && isSameDay(selectedDate, day),

              onDaySelected: (selectedDay, focusedDay) {
                if (!_isAvailableDay(selectedDay)) return;

                setState(() {
                  selectedDate = selectedDay;
                  selectedTime = null;
                  _focusedDay = focusedDay;
                });
              },

              // ================= CALENDAR STYLE =================
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                cellMargin: EdgeInsets.all(6.r),

                // أيام عادية
                defaultTextStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Get.theme.colorScheme.hint,
                ),

                // عطلة
                weekendTextStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Get.theme.colorScheme.hint,
                ),

                // أيام غير متاحة
                disabledTextStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Get.theme.colorScheme.disabled,
                  fontWeight: FontWeight.w400,
                ),

                // اليوم المختار
                selectedDecoration: BoxDecoration(
                  color: AppColor.secondaryColor,
                  shape: BoxShape.circle,
                  boxShadow: AppStyles.primaryShadow(),
                ),
                selectedTextStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),

                // اليوم الحالي
                todayDecoration: BoxDecoration(
                  color: AppColor.primaryColor.changeOpacity(0.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.primaryColor, width: 1.5),
                ),
                todayTextStyle: TextStyle(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ),
          16.height,

          if (selectedDate != null) ...[
            TitleText(title: AppTR.t.select_time),
            10.height,
            Wrap(
              spacing: 6.w,
              runSpacing: 8.h,
              children:
                  (availableTimes[DateFormat(
                            'yyyy-MM-dd',
                          ).format(selectedDate!)] ??
                          [])
                      .map((time) => _buildTimeSlot(time))
                      .toList(),
            ),
            24.height,
          ],
        ],
      ),
    );
  }

  Widget _buildTimeSlot(String time) {
    final isSelected = selectedTime == time;
    return InkWell(
      onTap: () => setState(() => selectedTime = time),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.secondaryColor : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColor.secondaryColor : Colors.grey.shade300,
          ),
        ),
        child: Text(
          time,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildStepTwo() {
    return SingleChildScrollView(
      child: Column(
        children: [
          BuildInfoCard(
            title: AppTR.t.current_symptoms,
            child: Wrap(
              spacing: 8.w,
              children: symptoms.map((symptom) {
                return ChoiceChip(
                  label: Text(symptom),
                  selected: selectedSymptoms[symptom] ?? false,
                  onSelected: (value) {
                    final noSymptomsKey = AppTR.t.no_symptoms_follow_up;
                    setState(() {
                      if (symptom == noSymptomsKey && value == true) {
                        selectedSymptoms.updateAll((key, _) => false);
                        selectedSymptoms[symptom] = true;
                      } else {
                        selectedSymptoms[noSymptomsKey] = false;
                        selectedSymptoms[symptom] = value ?? false;
                      }
                    });
                  },
                  selectedColor: AppColor.secondaryColor,
                  labelStyle: TextStyle(
                    color: (selectedSymptoms[symptom] ?? false)
                        ? Colors.white
                        : Colors.black,
                  ),
                );
              }).toList(),
            ),
          ),

          ///
          BuildInfoCard(
            title: AppTR.t.problem_duration,
            child: Wrap(
              spacing: 8,
              children: SelectedDuration.values.map((duration) {
                final isSelected = selectedDuration == duration;

                return ChoiceChip(
                  label: Text(duration.title()),
                  selected: isSelected,
                  selectedColor: AppColor.secondaryColor,
                  onSelected: (_) {
                    setState(() {
                      selectedDuration = duration;
                    });
                  },
                );
              }).toList(),
            ),
          ),

          ///
          BuildInfoCard(
            title: AppTR.t.previous_doctor_visit,
            child: Column(
              children: [
                Row(
                  children: [
                    YesNoRadio(
                      label: AppTR.t.yes,
                      value: true,
                      groupValue: visitedDoctorBefore,
                      onChanged: (value) {
                        setState(() {
                          visitedDoctorBefore = value;
                        });
                      },
                    ),
                    YesNoRadio(
                      label: AppTR.t.no,
                      value: false,
                      groupValue: visitedDoctorBefore,
                      onChanged: (value) {
                        setState(() {
                          visitedDoctorBefore = value;
                        });
                      },
                    ),
                  ],
                ),

                if (visitedDoctorBefore) ...[
                  4.height,
                  TextInputField(
                    controller: previousTreatmentController,
                    hintText: AppTR.t.medicine_or_procedure,
                  ),
                ],
              ],
            ),
          ),

          ///
          BuildInfoCard(
            title: AppTR.t.current_medicines,
            child: TextInputField(
              controller: currentMedicationsController,
              hintText: AppTR.t.medicine_names_or_none,
            ),
          ),

          ///
          BuildInfoCard(
            title: AppTR.t.drug_allergy,
            child: Column(
              children: [
                Row(
                  children: [
                    YesNoRadio(
                      label: AppTR.t.yes,
                      value: true,
                      groupValue: hasDrugAllergy,
                      onChanged: (value) {
                        setState(() {
                          hasDrugAllergy = value;
                        });
                      },
                    ),
                    YesNoRadio(
                      label: AppTR.t.no,
                      value: false,
                      groupValue: hasDrugAllergy,
                      onChanged: (value) {
                        setState(() {
                          hasDrugAllergy = value;
                        });
                      },
                    ),
                  ],
                ),

                if (hasDrugAllergy) ...[
                  4.height,
                  TextInputField(
                    controller: allergyDetailsController,
                    hintText: AppTR.t.mention_medicine_name,
                  ),
                ],
              ],
            ),
          ),

          BuildInfoCard(
            title: AppTR.t.medical_reports,
            child: Center(
              child: MedicalReportsPicker(
                onChanged: (files) {
                  medicalReports = files;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }


}
