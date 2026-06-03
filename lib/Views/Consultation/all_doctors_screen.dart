import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Views/Consultation/doctor_profile_screen.dart';
import 'package:find_medicine/Views/Consultation/Widgets/doctor_card.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/Widgets/text_input_field.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllDoctorsScreen extends StatefulWidget {
  const AllDoctorsScreen({super.key});

  @override
  State<AllDoctorsScreen> createState() => _AllDoctorsScreenState();
}

class _AllDoctorsScreenState extends State<AllDoctorsScreen> {
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = .new();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // لتتبع الفلتر المختار
  int _selectedFilterIndex = 0;
  final List<String> _filters = ["الكل", "جلدية", "أطفال", "تغذية", "عظام"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.searchDoctor),

      body: Column(
        children: [

          Container(
            padding: EdgeInsets.symmetric(vertical: 16.r),
            color: Colors.white,
            child: Column(
              children: [

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: TextInputField(
                    controller: searchController,
                    hintText: AppTR.t.searchByNameOrSpecialty,
                    isSearch: true,
                  ),
                ),
                16.height,

                SizedBox(
                  height: 40.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.r),
                    itemCount: _filters.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsetsDirectional.only(end: 8.r),
                        child: ChoiceChip(
                          label: Text(_filters[index]),
                          selected: _selectedFilterIndex == index,
                          onSelected: (selected) {
                            setState(() {
                              _selectedFilterIndex = index;
                              /// ToDO
                            });
                          },
                          labelStyle: TextStyle(
                            color: _selectedFilterIndex == index
                                ? Colors.white
                                : Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                          selectedColor: AppColor.secondaryColor,
                          backgroundColor: Colors.white,
                          shape: StadiumBorder(
                            side: BorderSide(
                              color: AppColor.secondaryColor.changeOpacity(0.3),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16.r),
              itemCount: 24,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 16.r),
                  child: GestureDetector(
                    onTap: () =>
                        NavigatorHelper.jump(to: () => DoctorProfileScreen()),
                    child: DoctorCard(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
