import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';

mixin AppPicker {
  static final ImagePicker _picker = ImagePicker();
  /* ================= IMAGE PICKER ================= */
  static Future<File?> image({ImageSource source = ImageSource.gallery}) async {
    try {
      var result = await _picker.pickImage(source: source, imageQuality: 85);
      if (result == null) return null;
      return File(result.path);
    } catch (e) {
      return null;
    }
  }

  static Future<List<File>> images() async {
    try {
      return (await _picker.pickMultiImage(
        imageQuality: 85,
      )).map((e) => File(e.path)).toList();
    } catch (e) {
      return [];
    }
  }

  /* ================= FILE PICKER ================= */

  /// Pick single file (image / pdf / any)
  static Future<File?> file({
    List<String>? allowedExtensions,
    FileType type = FileType.custom,
  }) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: type,
        allowMultiple: false,
        allowedExtensions: allowedExtensions,
      );

      if (result == null || result.files.single.path == null) {
        return null;
      }

      return File(result.files.single.path!);
    } catch (_) {
      return null;
    }
  }

  /// Pick multiple files
  static Future<List<File>> files({
    List<String>? allowedExtensions,
    FileType type = FileType.custom,
  }) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: type,
        allowMultiple: true,
        allowedExtensions: allowedExtensions,
      );

      if (result == null) return [];

      return result.files
          .where((e) => e.path != null)
          .map((e) => File(e.path!))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /* ================= DATE PICKER ================= */

  static Future<DateTime?> date({
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    var now = DateTime.now();
    var fd = firstDate ?? DateTime(now.year - 10);
    var ld = firstDate ?? DateTime(now.year + 10);
    return await showDatePicker(
      context: Get.overlayContext!,
      firstDate: fd,
      lastDate: ld,
      currentDate: DateTime.now(),
      initialDate: initialDate,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
  }
}
