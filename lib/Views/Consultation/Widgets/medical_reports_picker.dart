import 'dart:io';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/app_bottom_sheet.dart';
import 'package:find_medicine/Helpers/app_picker_helper.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:find_medicine/Widgets/custom_divider.dart';
import 'package:find_medicine/Widgets/iInfo_tile.dart';
import 'package:find_medicine/enums.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MedicalReportsPicker extends StatefulWidget {
  final ValueChanged<List<File>> onChanged;
  const MedicalReportsPicker({super.key, required this.onChanged});

  @override
  State<MedicalReportsPicker> createState() => _MedicalReportsPickerState();
}

class _MedicalReportsPickerState extends State<MedicalReportsPicker> {
  final List<Attachment> _attachments = [];

  bool get hasFiles => _attachments.isNotEmpty;

  void _notifyParent() {
    final fileList = _attachments.map((attachment) => attachment.file).toList();
    widget.onChanged(fileList);
  }

  /* ================= PICK ACTION ================= */

  Future<void> _pickOptions() async {
    AppBottomSheet.show(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InfoTile(
              title: AppTR.t.choose_images,
              icon: Icons.image,
              onTap: () async {
                Get.back();
                final images = await AppPicker.images();
                if (images.isNotEmpty) {
                  setState(() {
                    for (var imageFile in images) {
                      _attachments.add(Attachment.fromFile(imageFile));
                    }
                  });
                  _notifyParent();
                }
              },
            ),
            CustomDivider(),
            InfoTile(
              title: AppTR.t.choose_pdf,
              icon: Icons.picture_as_pdf,
              onTap: () async {
                Get.back();
                final file = await AppPicker.file(allowedExtensions: ['pdf']);
                if (file != null) {
                  setState(() {
                    _attachments.add(Attachment.fromFile(file));
                  });
                  _notifyParent();
                }
              },
            ),
            12.height,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: hasFiles ? _filesView() : _emptyView(),
    );
  }

  Widget _emptyView() {
    return InkWell(
      onTap: _pickOptions,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 80.h,
        width: Get.width * 0.5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.upload_file, size: 36.sp, color: Colors.grey),
            8.height,
            Text(
              AppTR.t.add_medical_reports,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filesView() {
    final displayAttachments = _attachments.take(4).toList();
    final extraCount = _attachments.length - 4;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ...displayAttachments.map(_fileItem),
        if (extraCount > 0) _moreItem(extraCount),
        _addMoreItem(),
      ],
    );
  }

  Widget _fileItem(Attachment attachment) {
    final isPdf = attachment.type == AttachmentType.pdf;

    return GestureDetector(
      onTap: () => _previewFile(attachment),
      child: Stack(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade100,
              image: isPdf
                  ? null
                  : DecorationImage(
                      image: FileImage(attachment.file),
                      fit: BoxFit.cover,
                    ),
            ),
            child: isPdf
                ? Center(
                    child: Icon(
                      Icons.picture_as_pdf,
                      size: 40.sp,
                      color: Colors.red,
                    ),
                  )
                : null,
          ),
          Positioned(
            top: 4,
            right: 4,
            child: InkWell(
              onTap: () {
                setState(() {
                  _attachments.remove(attachment);
                });
                _notifyParent();
              },

              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black54,
                ),
                child: const Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _moreItem(int count) {
    return InkWell(
      onTap: _previewRemainingFiles,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 90.w,
        height: 90.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: Colors.black.changeOpacity(0.6),
        ),
        child: Text(
          '+$count',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _addMoreItem() {
    return InkWell(
      onTap: _pickOptions,
      child: Container(
        width: 90.w,
        height: 90.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColor.borderColor),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _previewFile(Attachment attachment) async {
    final isPdf = attachment.type == AttachmentType.pdf;

    await AppBottomSheet.show(
      isScrollControlled: true,
      child: SizedBox(
        height: Get.height * 0.85,
        child: Column(
          children: [
            /// Header
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Text(
                    AppTR.t.preview_file,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: Get.back,
                  ),
                ],
              ),
            ),
            CustomDivider(),

            /// Content
            Expanded(
              child: isPdf
                  ? PDFView(
                      filePath: attachment.file.path,
                      enableSwipe: true,
                      swipeHorizontal: false,
                      autoSpacing: true,
                      pageFling: true,
                      onError: (error) => SnackBarHelper.showSnackBar(
                        message: AppTR.t.failed_to_open_pdf,
                        error: true,
                      ),
                    )
                  : InteractiveViewer(
                      child: Image.file(
                        attachment.file,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _previewRemainingFiles() async {
    final remainingFiles = _attachments.skip(4).toList();

    await AppBottomSheet.show(
      isScrollControlled: true,
      child: SizedBox(
        height: Get.height * 0.85,
        child: Column(
          children: [
            /// ===== Header =====
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                // ... (header content is correct)
              ),
            ),
            CustomDivider(),

            /// ===== Grid =====
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: remainingFiles.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 8.h,
                ),
                itemBuilder: (_, index) {
                  // FIXED: Changed 'file' to 'attachment' for clarity.
                  final attachment = remainingFiles[index];
                  // FIXED: Used the enum for checking the type.
                  final isPdf = attachment.type == AttachmentType.pdf;

                  return GestureDetector(
                    onTap: () {
                      Get.back();
                      _previewFile(attachment);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: Colors.grey.shade100,
                        image: isPdf
                            ? null
                            : DecorationImage(
                                image: FileImage(attachment.file),
                                fit: BoxFit.cover,
                              ),
                      ),
                      child: isPdf
                          ? const Center(
                              child: Icon(
                                Icons.picture_as_pdf,
                                size: 36,
                                color: Colors.red,
                              ),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
