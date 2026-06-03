import 'package:find_medicine/Models/API/user_model.dart';
import 'package:find_medicine/Models/Custom/api_status_model.dart';
import 'package:find_medicine/Models/Custom/pagination_model.dart';

class ApiBaseResponse<T> {
  ApiStatusModel? status;
  Map<String, dynamic>? errors;
  T? data;
  PaginationModel? pagination;

  ApiBaseResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      ///? --- ITEM ---
      if (T == LoginResponseModel) {
        data = LoginResponseModel.fromJson(json['data']) as T;
      } else if (T == UserModel) {
        data = UserModel.fromJson(json['data']) as T;
      }

      ///? --- List ---
    }
    status = json['status'] != null
        ? ApiStatusModel.fromJson(json['status'])
        : null;
    errors = json['errors'];
    pagination = json['pagination'] != null
        ? PaginationModel.fromJson(json['pagination'])
        : null;
  }
}
