import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Views/Consultation/Widgets/consultation_card.dart';
import 'package:find_medicine/generated/assets.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'dart:io';

import 'package:flutter/material.dart';

enum DeliveryOption {
  standard,
  fast;

  String get title {
    switch (this) {
      case DeliveryOption.standard:
        return AppTR.t.normalDelivery;
      case DeliveryOption.fast:
        return AppTR.t.fastDelivery;
    }
  }

  String get subtitle {
    switch (this) {
      case DeliveryOption.standard:
        return AppTR.t.free;
      case DeliveryOption.fast:
        return "${AppTR.t.paid} (+15.00)";
    }
  }

  IconData get icon {
    switch (this) {
      case DeliveryOption.standard:
        return Icons.local_shipping_outlined;
      case DeliveryOption.fast:
        return Icons.flash_on_rounded;
    }
  }
}

enum AppPaymentMethod {
  payPal,
  cashDelivery,
  stripe;

  String title() {
    switch (this) {
      case AppPaymentMethod.payPal:
        return AppTR.t.pay_pal;
      case AppPaymentMethod.cashDelivery:
        return AppTR.t.cash_delivery;
      case AppPaymentMethod.stripe:
        return AppTR.t.stripe;
    }
  }

  String icon() {
    switch (this) {
      case AppPaymentMethod.payPal:
        return Assets.iconsPaypal;
      case AppPaymentMethod.cashDelivery:
        return Assets.iconsCashDelivery;
      case AppPaymentMethod.stripe:
        return Assets.iconsStripe;
    }
  }
}

enum SelectedDuration {
  days,
  weeks,
  months;

  String title() {
    /// TODO: TRANSLATE
    switch (this) {
      case SelectedDuration.days:
        return "Days";
      case SelectedDuration.weeks:
        return "Weeks";
      case SelectedDuration.months:
        return "Months";
    }
  }
}

enum AttachmentType { image, pdf, unknown }

class Attachment {
  final File file;
  final AttachmentType type;

  Attachment({required this.file, required this.type});

  static Attachment fromFile(File file) {
    final path = file.path.toLowerCase();
    if (path.endsWith('.pdf')) {
      return Attachment(file: file, type: AttachmentType.pdf);
    } else if (path.endsWith('.jpg') ||
        path.endsWith('.jpeg') ||
        path.endsWith('.png')) {
      return Attachment(file: file, type: AttachmentType.image);
    }
    // للأنواع الأخرى غير المدعومة
    return Attachment(file: file, type: AttachmentType.unknown);
  }
}

enum ConsultationStatus {
  upcoming,
  completed,
  canceled;

  String get title {
    switch (this) {
      case ConsultationStatus.upcoming:
        return "upcoming";
      case ConsultationStatus.completed:
        return "completed";
      case ConsultationStatus.canceled:
        return "canceled";
    }
  }

  IconData get icon {
    switch (this) {
      case ConsultationStatus.upcoming:
        return Icons.event_note;
      case ConsultationStatus.completed:
        return Icons.history;
      case ConsultationStatus.canceled:
        return Icons.event_busy_outlined;
    }
  }

  Color get color {
    switch (this) {
      case ConsultationStatus.upcoming:
        return const Color(0xFF30638E);
      case ConsultationStatus.completed:
        return const Color(0xFF1E8449);
      case ConsultationStatus.canceled:
        return Colors.grey.shade600;
    }
  }

  String get emptyMessage {
    switch (this) {
      case ConsultationStatus.upcoming:
        return "لا يوجد لديك استشارات قادمة";
      case ConsultationStatus.completed:
        return "لم تقم بإكمال أي استشارة بعد";
      case ConsultationStatus.canceled:
        return "لا يوجد استشارات ملغاة";
    }
  }

  List<Widget> get actionButtons {
    switch (this) {
      case ConsultationStatus.upcoming:
        return [CancelButton(), 8.width, JoinNowButton()];
      case ConsultationStatus.completed:
        return [ViewPrescriptionButton(), 8.width, RateDoctorButton()];
      case ConsultationStatus.canceled:
        return [BookAgainButton(onPressed: () => print("Booking Again..."))];
    }
  }
}
