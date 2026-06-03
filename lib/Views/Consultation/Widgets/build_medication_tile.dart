import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildMedicationTile extends StatelessWidget {
  final Medicine medicine;
  const BuildMedicationTile({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "1. Amoxicillin 500mg",
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: AppColor.primaryColor.changeOpacity(0.6),
            ),
          ),
          8.height,
          _buildDetailRow(Icons.rule, AppTR.t.instructions, "قرص واحد 3 مرات يومياً"),
          _buildDetailRow(Icons.update, AppTR.t.duration, "لمدة 7 أيام"),
          //   if (med['notes'] != null && med['notes'].isNotEmpty)
          _buildDetailRow(Icons.info_outline, AppTR.t.notes, "بعد الأكل"),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Padding(
      padding: EdgeInsets.only(top: 4.r, right: 16.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16.sp, color: Colors.grey.shade500),
          8.width,
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          12.width,
          Expanded(
            child: Text(value, style: TextStyle(fontSize: 14.sp)),
          ),
        ],
      ),
    );
  }
}
