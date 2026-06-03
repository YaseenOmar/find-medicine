import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Models/Custom/api_base_response.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';

mixin ApiHelper {
  final SharedPreferencesController _shared =
      SharedPreferencesController.instance;

  Future<Map<String, String>> get apiHeaders async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Connection': 'keep-alive',
      'Accept-Language': _shared.language,
      'X-Client-Fcm-Token': _shared.fcm ?? '',
    };

    final token = await _shared.token;
    if (token != null) {
      headers['Authorization'] = token;
    }

    return headers;
  }

  void handleErrors(ApiBaseResponse? baseResponse) {
    if (baseResponse == null) return;
    if (baseResponse.errors != null) {
      Map<String, dynamic> errors = baseResponse.errors!;
      if (errors.isNotEmpty) {
        String firstKey = errors.keys.first;
        List<dynamic> firstValue = errors[firstKey] ?? [];
        if (firstValue.isNotEmpty) {
          String message = firstValue.first.toString();
          SnackBarHelper.showSnackBar(message: message, error: true);
        }
      }
    } else if (baseResponse.status != null) {
      SnackBarHelper.showSnackBar(
        message: baseResponse.status!.message,
        error: true,
      );
    }
  }
}
