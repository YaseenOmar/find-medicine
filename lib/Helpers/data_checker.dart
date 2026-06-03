import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';

mixin DataChecker {
  bool checkText({required String text, required String message}) {
    if (text.trim().isEmpty) {
      SnackBarHelper.showSnackBar(message: message, error: true);
      return false;
    }
    return true;
  }

  bool checkEmail({required String email, required String message}) {
    if (email.trim().isEmpty) {
      SnackBarHelper.showSnackBar(message: AppTR.t.emailEmpty, error: true);
      return false;
    } else if (!RegExp(
      r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$",
    ).hasMatch(email.trim())) {
      SnackBarHelper.showSnackBar(message: AppTR.t.invalidEmail, error: true);
      return false;
    }
    return true;
  }
  bool checkPasswords({
    required String pass1,
    required String pass2,
    required String emptyMessage,
    required String mismatchMessage,
  }) {

    if (!checkText(text: pass1, message: emptyMessage) || !checkText(text: pass2, message: emptyMessage)) {
      return false;
    }

    if (pass1 != pass2) {
      SnackBarHelper.showSnackBar(message: mismatchMessage, error: true);
      return false;
    }

    return true;
  }
}
