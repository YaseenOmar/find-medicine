import 'dart:convert';
import 'package:find_medicine/API/api_helper.dart';
import 'package:find_medicine/API/api_settings.dart';
import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:find_medicine/Models/API/user_model.dart';
import 'package:find_medicine/Models/Custom/api_base_response.dart';
import 'package:find_medicine/Shared_Preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthApiController with ApiHelper {
  Future<LoginResponseModel?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiSettings.login),
        headers: await apiHeaders,
        body: json.encode({'email': email, 'password': password}),
      );
      var baseResponse = ApiBaseResponse<LoginResponseModel>.fromJson(
        jsonDecode(response.body),
      );
      if (response.statusCode == 200) {
        return baseResponse.data;
      } else if (response.statusCode != 500) {
        handleErrors(baseResponse);
      } else {
        SnackBarHelper.showSnackBar(message: 'server error', error: true);
      }

      return null;
    } catch (e) {
      debugPrint('Error: $e');
      return null;
    }
  }

  Future<void> saveFcm() async {
    try {
      await http.post(
        Uri.parse(ApiSettings.userToken),
        headers: await apiHeaders,
        body: {'fcm_token': SharedPreferencesController.instance.fcm ?? ''},
      );
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  Future<bool> deleteAccount({required String password}) async {
    try {
      final response = await http.post(
        Uri.parse(ApiSettings.deleteAccount),
        headers: await apiHeaders,
        body: json.encode({'password': password}),
      );

      final baseResponse = ApiBaseResponse.fromJson(jsonDecode(response.body));

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode != 500) {
        handleErrors(baseResponse);
        return false;
      } else {
        SnackBarHelper.showSnackBar(message: 'Server error', error: true);
        return false;
      }
    } catch (e) {
      debugPrint('Delete account error: $e');
      return false;
    }
  }

  Future<LoginResponseModel?> register(
    String firstName,
    String lastName,
    String email,
    String password,
    String dateOfBirth,
    String fcmToken,
  ) async {
    try {
      final body = {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'date_of_birth': dateOfBirth,
        'fcm_token': fcmToken,
      };

      final response = await http.post(
        Uri.parse(ApiSettings.register),
        headers: await apiHeaders,
        body: body,
      );

      if (response.body.isEmpty) {
        return null;
      }

      final json = jsonDecode(response.body);
      final baseResponse = ApiBaseResponse<LoginResponseModel>.fromJson(json);

      if (response.statusCode == 200) {
        return baseResponse.data;
      }
      handleErrors(baseResponse);
      return null;
    } catch (e) {
      debugPrint('🔥 [REGISTER ERROR] $e');
      return null;
    }
  }
}
