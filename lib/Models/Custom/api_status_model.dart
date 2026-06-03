class ApiStatusModel {
  bool? success;
  String? message;
  int? code;

  ApiStatusModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    code = json['code'];
  }
}
