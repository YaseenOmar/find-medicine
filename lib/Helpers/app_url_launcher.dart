import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUrlLauncher {
  AppUrlLauncher._();

  static Future<void> openPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    await _launch(uri);
  }

  static Future<void> openWhatsApp({required String phone}) async {
    final cleaned = phone.replaceAll(' ', '');
    final uri = Uri.parse('https://wa.me/$cleaned');

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _showWhatsAppNotInstalled();
    }
  }

  static Future<void> openEmail(String email) async {
    final uri = Uri.parse('mailto:$email');
    await _launch(uri);
  }

  static Future<void> _launch(Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $uri';
    }
  }

  static void _showWhatsAppNotInstalled() {
    SnackBarHelper.showSnackBar(message: 'تطبيق واتساب غير مثبت على الجهاز');
  }
  /// تفتح خرائط Google للموقع المدخل
  static Future<void> openMap(String address) async {
    // URL مخصص لجوجل مابس
    final Uri googleMapUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
    );

    if (await canLaunchUrl(googleMapUrl)) {
      await launchUrl(googleMapUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'لا يمكن فتح الخريطة لهذا العنوان: $address';
    }
  }
}
